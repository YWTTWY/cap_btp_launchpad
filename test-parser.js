const fs = require('fs');
const path = require('path');

// ==========================================
// 1. 테스트용 설정 (기존 CONFIG에서 필요한 부분만 가져옴)
// ==========================================
const CONFIG = {
    // 실제 CDS 파일 경로가 맞는지 확인해주세요!
    schemaPath: path.join(__dirname, 'db/master/master_w.cds'), 
};

// ==========================================
// 2. 검증할 함수 (정규식 버전)
// ==========================================
function extractEntityMetadata(cdsPath) {
    if (!fs.existsSync(cdsPath)) { 
        console.error(`❌ DB 스키마 파일 없음: ${cdsPath}`); 
        process.exit(1); 
    }

    const content = fs.readFileSync(cdsPath, 'utf8');
    const results = [];

    // 정규식: @title(선택) + entity 키워드 + 이름 + Body
    const entityRegex = /((?:@title\s*:\s*'[^']+'[\s\S]*?)?)\bentity\s+([a-zA-Z0-9_]+)[^\{]*\{([\s\S]*?)\}/g;
    
    let match;
    while ((match = entityRegex.exec(content)) !== null) {
        const annotationBlock = match[1]; // @title 영역
        const entityName = match[2];      // Entity 이름
        const body = match[3];            // Body 영역

        // Title 추출
        let title = entityName; 
        if (annotationBlock) {
            const titleMatches = annotationBlock.match(/@title\s*:\s*'([^']+)'/);
            if (titleMatches) {
                title = titleMatches[1];
            }
        }

        // Field 추출
        const fields = [];
        const lines = body.split('\n');
        lines.forEach(line => {
            const trimmedLine = line.trim();
            if (trimmedLine.startsWith('//')) return; 

            const fieldMatch = trimmedLine.match(/^(?:key\s+)?([a-zA-Z0-9_]+)\s*:/);
            if (fieldMatch) {
                fields.push(fieldMatch[1]);
            }
        });

        results.push({ entity: entityName, title: title, fields: fields });
    }

    return results;
}

// ==========================================
// 3. 실행 및 로그 출력
// ==========================================
console.log(`🔍 CDS 파싱 테스트 시작: ${CONFIG.schemaPath}\n`);

try {
    const results = extractEntityMetadata(CONFIG.schemaPath);

    console.log(`✅ 총 ${results.length}개의 엔티티가 발견되었습니다.\n`);
    console.log('='.repeat(80));
    console.log(`| ${'Entity Name'.padEnd(20)} | ${'Title (한글 제목)'.padEnd(30)} | Fields Count |`);
    console.log('='.repeat(80));

    results.forEach(item => {
        const entityLog = item.entity.padEnd(10);
        // 한글 포함된 문자열 길이 보정 (대략적으로)
        const titleLog = item.title.padEnd(15 - (item.title.length - [...item.title].length)); 
        
        console.log(`| ${entityLog} | ${titleLog} | ${item.fields}`);
        
        // 필드 목록을 자세히 보고 싶으면 아래 주석 해제
        // console.log(`  └─ Fields: ${item.fields.join(', ')}`);
    });
    console.log('='.repeat(80));

} catch (e) {
    console.error("❌ 테스트 중 에러 발생:", e);
}