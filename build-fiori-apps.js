/**
 * 🚀 Fiori Apps Bulk Generator (Fiori 앱 일괄 생성 스크립트)
 * ==============================================================================
 * * [개요]
 * 지정된 CDS 스키마 파일(Entity, @title)을 파싱하여, 
 * 템플릿 앱을 복제하고 설정(manifest, i18n, README 등)을 변경하여 대량의 앱을 자동 생성합니다.
 * 
 * * [🛠 사용 방법 / Usage]
 * * 1. 설정 확인 (Configuration)
 * - 코드 상단의 'CONFIG' 객체에서 템플릿 폴더명, 서비스 경로, 스키마 경로가 맞는지 확인합니다.
 * * 2. 스크립트 실행 (Run Script)
 * $ node build-fiori-apps.js
 * -> 실행 후 'app/' 폴더 안에 앱들이 생성되고, 루트에 'mta_snippets_....txt' 파일이 생성됩니다.
 * * 3. 의존성 설치 (Install Dependencies)
 * $ npm install
 * -> 새로 생성된 앱들의 package.json이 반영되도록 루트에서 실행합니다.
 * (필요 시 에러 방지를 위해 'rm -rf node_modules package-lock.json' 후 실행)
 * * 4. 배포 설정 적용 (Update mta.yaml)
 * - 생성된 'mta_snippets_yyyyMMddHHmm.txt' 파일을 엽니다.
 * - [1] Modules 내용: mta.yaml의 'modules:' 섹션 아래에 복사+붙여넣기
 * - [2] Resources 내용: mta.yaml의 HTML5 Deployer 모듈(예: ...-app-content) 내
 * 'build-parameters' -> 'requires' 섹션 아래에 복사+붙여넣기
 * * 5. 실행 테스트
 * $ cds watch --profile hybrid
 * * ==============================================================================
 */


const fs = require('fs');
const path = require('path');

// ==========================================
// 1. 설정 영역
// ==========================================
const CONFIG = {
    // 복제할 템플릿 정보 (수정할 필요 없음)
    template: {
        entity: 'ZWTEST',               // 원본에서 쓰인 Entity 이름
        appId: 'zwtest',                // 원본 manifest.json의 id
        folderName: 'zwtest',           // 복사할 원본 앱 폴더명
        appTitle: 'appTitle',          // i18n에서 찾을 제목 키
        appDescription: 'appDescription'
    },


    // TODO 각 프로퍼티 값 수정 필요
    // servicePath: 'master-w',                                    // 예시) srv/master/'master-f'-service.cds
    // serviceName: 'MasterWService',                              // 예시) srv/master/master-f-service.cds 내부 정의한 서비스명
    // namespace: 'master',                                        // 피오리 앱 생성 시 정의한 네임스페이스
    // schemaPath: path.join(__dirname, 'db/master/master_w.cds'), // 스키마 저장 위치

    servicePath: 'master-f',                                    // 예시) srv/master/'master-f'-service.cds
    serviceName: 'MasterFService',                              // 예시) srv/master/master-f-service.cds 내부 정의한 서비스명
    namespace: 'master',                                        // 피오리 앱 생성 시 정의한 네임스페이스
    schemaPath: path.join(__dirname, 'db/master/master_f.cds'), // 스키마 저장 위치
};



// ==========================================
// 2. 도우미 함수들
// ==========================================

/**
 * CDS 파일을 정교하게 파싱하여 앱 메타데이터를 추출합니다.
 *  * * @param {string} cdsPath - 분석할 .cds 파일의 절대 경로
 *  * @returns {Array} - [{ entity: '이름', title: '한글제목', fields: [] }, ...] 형태의 배열
 */
function extractEntityMetadata(cdsPath) {
    if (!fs.existsSync(cdsPath)) { 
        console.error(`❌ DB 스키마 파일 없음: ${cdsPath}`); 
        process.exit(1); 
    }

    const content = fs.readFileSync(cdsPath, 'utf8');
    const results = [];

    // [정규식 설명]
    // 1. ((?:@title\s*:\s*'[^']+'[\s\S]*?)?) : Entity 정의 '앞'에 있는 @title 및 데코레이터를 찾음 (그룹 1)
    // 2. \bentity\s+ : 'entity'라는 단어가 명확히 있어야 함 (namespace master; 와 구분됨)
    // 3. ([a-zA-Z0-9_]+) : Entity 이름 (그룹 2)
    // 4. [^\{]* : 이름 뒤 ~ 중괄호 앞까지 (managed 등)
    // 5. \{([\s\S]*?)\} : 중괄호 안의 Body 내용 (그룹 3)
    const entityRegex = /((?:@title\s*:\s*'[^']+'[\s\S]*?)?)\bentity\s+([a-zA-Z0-9_]+)[^\{]*\{([\s\S]*?)\}/g;
    
    let match;
    // 파일 전체를 훑으며 Entity가 나올 때마다 반복
    while ((match = entityRegex.exec(content)) !== null) {
        const annotationBlock = match[1]; // Entity 정의 윗부분 (@title 포함)
        const entityName = match[2];      // Entity 이름
        const body = match[3];            // Entity 내부 (필드 정의)

        // 1. Title 추출 (Entity 정의 윗부분에서 찾기)
        let title = entityName; 
        if (annotationBlock) {
            // @title : '제목' 패턴 찾기
            const titleMatches = annotationBlock.match(/@title\s*:\s*'([^']+)'/);
            if (titleMatches) {
                title = titleMatches[1];
            }
        }

        // 2. 필드 목록 추출 (Body에서 찾기)
        const fields = [];
        const lines = body.split('\n');
        lines.forEach(line => {
            const trimmedLine = line.trim();
            if (trimmedLine.startsWith('//')) return; // 주석 무시

            // 'key 필드명 :' 또는 '필드명 :' 패턴 찾기
            const fieldMatch = trimmedLine.match(/^(?:key\s+)?([a-zA-Z0-9_]+)\s*:/);
            if (fieldMatch) {
                fields.push(fieldMatch[1]);
            }
        });

        results.push({ entity: entityName, title: title, fields: fields });
    }

    return results;
}

/**
 * Entity 이름과 필드 목록을 받아, 'annotations.cds' 파일 내용을 생성합니다.
 * 테이블(LineItem), 폼(FieldGroup), 레이아웃(Facets) 등을 자동 구성합니다.
 * * @param {string} entityName - 대상 Entity 이름
 * @param {string[]} fields - 필드(컬럼) 이름 배열
 * @returns {string} - 생성된 CDS Annotation 파일 내용
 */
function createAnnotationContent(entityName, fields) {
    const dataFields = fields.map(field => `            { $Type : 'UI.DataField', Value : ${field} }`).join(',\n');
    return `using ${CONFIG.serviceName} as service from '../../srv/master/${CONFIG.servicePath}-service';
    annotate service.${entityName} with @(
        UI.FieldGroup #GeneratedGroup : {
            $Type : 'UI.FieldGroupType',
            Data : [ 
            ${dataFields} 
            ],
        },
        UI.Facets : [
            {
                $Type : 'UI.ReferenceFacet',
                ID : 'GeneratedFacet1',
                Label : 'General Information',
                Target : '@UI.FieldGroup#GeneratedGroup',
            },
        ],
        UI.LineItem : [ 
        ${dataFields}
        ]
    );`;
}

/**
 * 단일 파일을 읽어서 필요한 내용을 치환(Replace)한 뒤 덮어씁니다.
 * package.json(이름), index.html(타이틀), i18n 등을 처리합니다.
 * * @param {string} filePath - 처리할 파일 경로
 * @param {object} targetConfig - 생성할 앱 설정 정보
 * @param {string} namespacedId - 네임스페이스가 적용된 App ID
 */
/**
 * 단일 파일을 읽어서 필요한 내용을 치환(Replace)한 뒤 덮어씁니다.
 */
function replaceInFile(filePath, targetConfig, namespacedId) {
    try {
        let content = fs.readFileSync(filePath, 'utf8');
        let isModified = false;
        const fileName = path.basename(filePath);

        // 1. package.json 수정
        if (fileName === 'package.json') {
            const pkg = JSON.parse(content);
            if (pkg.name !== namespacedId) {
                pkg.name = namespacedId;
                pkg.description = `${targetConfig.title}`;
                content = JSON.stringify(pkg, null, 2);
                isModified = true;
            }
        } 
        // 2. manifest.json 수정 (Service URI 변경 포함)
        else if (fileName === 'manifest.json') {
            const manifest = JSON.parse(content);
            
            // Service URI 업데이트
            if (manifest["sap.app"]?.dataSources?.mainService) {
                const newUri = `/odata/v4/${CONFIG.servicePath}/`;
                if (manifest["sap.app"].dataSources.mainService.uri !== newUri) {
                    manifest["sap.app"].dataSources.mainService.uri = newUri;
                    isModified = true;
                }
            }
            
            content = JSON.stringify(manifest, null, 2);
            
            // ID/Entity 텍스트 치환 (공통 로직 사용)
        }
        // 3. index.html
        else if (fileName === 'index.html') {
            const titleRegex = /<title>(.*?)<\/title>/i;
            
            if (titleRegex.test(content)) {
                const escapeHtml = (text) => {
                    if (!text) return text;
                    const map = {
                        '&': '&amp;',
                        '<': '&lt;',
                        '>': '&gt;',
                        '"': '&quot;',
                        "'": '&#039;'
                    };
                    return text.replace(/[&<>"']/g, function(m) { return map[m]; });
                };

                const encodedTitle = escapeHtml(targetConfig.title);
                content = content.replace(titleRegex, `<title>${encodedTitle}</title>`);
                isModified = true;
            }
        }
        // 4. README.md
        else if (fileName.toLowerCase() === 'readme.md') {
            content = generateReadmeContent(targetConfig, namespacedId);
            isModified = true;
        }
        // 5. i18n 및 기타 파일 수정
        else {
            if (fileName.startsWith('i18n') && fileName.endsWith('.properties')) {
                // App Title & Description 변경
                const titleRegex = new RegExp(`${CONFIG.template.appTitle}\\s*=.*`, 'g');
                if (titleRegex.test(content)) {
                    content = content.replace(titleRegex, `${CONFIG.template.appTitle}=${targetConfig.title}`);
                    isModified = true;
                }
                const descRegex = new RegExp(`${CONFIG.template.appDescription}\\s*=.*`, 'g');
                if (descRegex.test(content)) {
                    content = content.replace(descRegex, `${CONFIG.template.appDescription}=${targetConfig.title}`);
                    isModified = true;
                }
            }
        }

        // 6. [공통] 텍스트 일괄 치환 (ID, Entity, Namespace 등)
        // 이 로직이 마지막에 돌면서 README의 ## ztest 헤더도 ## zbzpw...로 바뀝니다.
        if (content.includes(CONFIG.template.folderName)) {
            content = content.replaceAll(CONFIG.template.folderName, targetConfig.appId);
            isModified = true;
        }
        if (content.includes(CONFIG.template.appId)) {
            content = content.replaceAll(CONFIG.template.appId, targetConfig.appId);
            isModified = true;
        }
        if (content.includes(CONFIG.template.entity)) {
            content = content.replaceAll(CONFIG.template.entity, targetConfig.entity);
            isModified = true;
        }

        // manifest.json의 경우 JSON 변환 로직 때문에 위에서 처리했으나, 
        // 혹시 모를 누락 방지를 위해 문자열 상태에서도 한 번 더 체크 (안전장치)
        if (isModified || content !== fs.readFileSync(filePath, 'utf8')) {
            fs.writeFileSync(filePath, content, 'utf8');
        }

    } catch (err) {
        console.error(`⚠️ 파일 처리 오류 (${filePath}):`, err.message);
    }
}

/**
 * 디렉토리를 재귀적으로 탐색하며 replaceInFile 함수를 호출합니다.
 * * @param {string} dir - 탐색할 디렉토리
 * @param {object} targetConfig - 타겟 설정
 * @param {string} namespacedId - 네임스페이스 ID
 */
function walkAndReplace(dir, targetConfig, namespacedId) {
    const files = fs.readdirSync(dir);
    files.forEach(file => {
        const filePath = path.join(dir, file);
        if (fs.statSync(filePath).isDirectory()) walkAndReplace(filePath, targetConfig, namespacedId);
        else if (/\.(json|xml|js|yaml|html|properties|md|cds)$/i.test(file)) replaceInFile(filePath, targetConfig, namespacedId);
    });
}

/**
 * app/services.cds 파일을 읽어서, 새로 생성된 앱의 Annotation 경로를 추가합니다.
 * 중복된 라인은 추가하지 않습니다.
 * * @param {string} appRootDir - app 폴더의 절대 경로
 * @param {Array} createdApps - 생성된 앱 정보 목록 (folder 프로퍼티 포함)
 */
function updateServiceCds(appRootDir, createdApps) {
    const serviceCdsPath = path.join(appRootDir, 'services.cds');
    let serviceContent = "";
    
    if (fs.existsSync(serviceCdsPath)) {
        serviceContent = fs.readFileSync(serviceCdsPath, 'utf8');
    }

    let addedCount = 0;
    createdApps.forEach(app => {
        const line = `using from './${app.folder}/annotations';`;
        if (!serviceContent.includes(line)) {
            serviceContent += `\n${line}`;
            addedCount++;
        }
    });

    fs.writeFileSync(serviceCdsPath, serviceContent.trim() + '\n', 'utf8');
    console.log(`📝 app/services.cds 업데이트 완료 (+${addedCount}개 라인 추가)`);
}

/**
 * 생성된 앱 목록을 바탕으로 배포용 MTA(mta.yaml) 설정 스니펫 파일을 생성합니다.
 * Modules 섹션과 Deployer Resources 섹션을 각각 생성합니다.
 * * @param {Array} createdApps - 생성된 앱 정보 목록
 * @param {string} namespace - 네임스페이스 (예: 'master')
 */
function generateMtaSnippets(createdApps, namespace) {
    let mtaModules = "";
    let mtaResources = "";

    createdApps.forEach(app => {
        // 네임스페이스가 있으면 결합, 없으면 그대로 사용
        const namespacedId = namespace ? `${namespace}${app.appId}` : app.appId;

        // 1. Modules 섹션
        mtaModules += `
        - name: ${namespacedId}
            type: html5
            path: app/${app.folder}
            build-parameters:
            build-result: dist
            builder: custom
            commands:
            - npm install
            - npm run build:cf
            supported-platforms: []\n`;

                // 2. Resources 섹션
                mtaResources += `
            - artifacts:
            - ${namespacedId}.zip
            name: ${namespacedId}
            target-path: app/\n`;
            });

    const outputText = `
        =========================================================
        [1] mta.yaml Modules (Add to 'modules')
        =========================================================
        ${mtaModules}

        =========================================================
        [2] mta.yaml Deployer Requires (Add to 'resources')
        =========================================================
        ${mtaResources}
        `;

    // yyyyMMddhhmm 형식 타임스탬프 생성
    const now = new Date();
    const yyyy = now.getFullYear();
    const mm = String(now.getMonth() + 1).padStart(2, '0'); // 월은 0부터 시작하므로 +1
    const dd = String(now.getDate()).padStart(2, '0');
    const hh = String(now.getHours()).padStart(2, '0');
    const min = String(now.getMinutes()).padStart(2, '0');
    const timestamp = `${yyyy}${mm}${dd}${hh}${min}`;

    // 파일명 생성
    const fileName = `mta_snippets_${CONFIG.servicePath}_${timestamp}.txt`;
    fs.writeFileSync(path.join(__dirname, fileName), outputText, 'utf8');
    console.log(`✨ '${fileName}' 파일 생성 완료!`);
}


/**
 * [NEW] README.md 내용을 아예 새로 생성하는 함수
 * 정규식 치환보다 훨씬 깔끔하고 유지보수가 쉽습니다.
 */
function generateReadmeContent(targetConfig, namespacedId) {
    const generationDate = new Date().toString(); // Fri Jan 23 2026 ... 포맷
    const serviceUrl = `http://localhost:4004/odata/v4/${CONFIG.servicePath}/`;
    const appUrl = `http://localhost:4004/${namespacedId}/index.html`;

    return `## Application Details
|               |
| ------------- |
|**Generation Date and Time**<br>${generationDate}|
|**App Generator**<br>SAP Fiori Application Generator|
|**App Generator Version**<br>1.20.1|
|**Generation Platform**<br>SAP Business Application Studio|
|**Template Used**<br>List Report Page V4|
|**Service Type**<br>Local CAP|
|**Service URL**<br>${serviceUrl}|
|**Module Name**<br>${targetConfig.appId}|
|**Application Title**<br>${targetConfig.title}|
|**Namespace**<br>${CONFIG.namespace}|
|**UI5 Theme**<br>sap_horizon|
|**UI5 Version**<br>1.144.0|
|**Enable TypeScript**<br>False|
|**Add Eslint configuration**<br>False|
|**Main Entity**<br>${targetConfig.entity}|

## ${targetConfig.appId}

${targetConfig.title}

### Starting the generated app

-   This app has been generated using the SAP Fiori tools - App Generator, as part of the SAP Fiori tools suite.  To launch the generated app, start your CAP project:  and navigate to the following location in your browser:

${appUrl}

#### Pre-requisites:

1. Active NodeJS LTS (Long Term Support) version and associated supported NPM version.  (See https://nodejs.org)`;
}



// ==========================================
// 3. 메인 실행 로직
// ==========================================

async function main() {
    console.log(`🚀 [build-fiori-apps] 시작...`);
    
    // 1. 메타데이터 추출
    const appsToCreate = extractEntityMetadata(CONFIG.schemaPath);
    console.log(`✅ 총 ${appsToCreate.length}개의 앱 생성을 준비합니다. (Namespace: ${CONFIG.namespace})`);

    const appRootDir = path.join(__dirname, 'app');
    if (!fs.existsSync(path.join(appRootDir, CONFIG.template.folderName))) {
        console.error(`❌ 원본 템플릿 없음: app/${CONFIG.template.folderName}`);
        return;
    }

    // 성공적으로 생성된 앱 정보를 저장할 배열
    const successfulApps = [];

    // 2. 앱 생성 루프
    for (const app of appsToCreate) {
        const targetConfig = {
            entity: app.entity,
            title: app.title,
            appId: app.entity.toLowerCase(), // 소문자 (예: zbzpw01t0082)
            folder: app.entity.toLowerCase() 
        };

        const namespacedId = CONFIG.namespace 
            ? `${CONFIG.namespace}${targetConfig.appId}` 
            : targetConfig.appId;

        const targetPath = path.join(appRootDir, targetConfig.folder);

        if (!fs.existsSync(targetPath)) {
            try {
                // A. 템플릿 복사
                fs.cpSync(path.join(appRootDir, CONFIG.template.folderName), targetPath, { 
                    recursive: true, 
                    filter: (src) => !src.includes('node_modules') && !src.includes('dist') && !src.includes(path.join('webapp', 'test'))
                });
                
                // B. 파일 내용 치환
                walkAndReplace(targetPath, targetConfig, namespacedId);

                // C. Annotation 생성
                if (app.fields && app.fields.length > 0) {
                    fs.writeFileSync(path.join(targetPath, 'annotations.cds'), createAnnotationContent(targetConfig.entity, app.fields), 'utf8');
                }
                
                console.log(`✅ 생성: ${targetConfig.folder} | ${app.title}`);
                
                // 성공 목록에 추가
                successfulApps.push(targetConfig);

            } catch (err) { console.error(`❌ 실패: ${targetConfig.folder}`, err); }
        } else {
            console.log(`⚠️ 스킵: ${targetConfig.folder} (이미 존재)`);
            // 이미 존재하는 앱도 MTA나 Service 업데이트 대상에 포함하려면 아래 주석 해제
            successfulApps.push(targetConfig); 
        }
    }

    // 3. 후처리 작업 (별도 함수로 분리됨)
    if (successfulApps.length > 0) {
        console.log(`\n🔧 후처리 작업 진행 중...`);
        updateServiceCds(appRootDir, successfulApps);
        generateMtaSnippets(successfulApps, CONFIG.namespace);
    }

    console.log(`\n🎉 모든 작업이 완료되었습니다.`);
}

main();