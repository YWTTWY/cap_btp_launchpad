namespace dataElements;

// =============================================================================
// 국내 펌뱅킹 외화 ZBZPF0... 
// =============================================================================

type Zbzpf01sysid       : String(30)    @title: '시스템 ID';
type Zbzpf01para1       : String(20)    @title: 'Parameters';
type Zbzpf01parav       : String(100)   @title: '값';
type Zbzpf01compnm      : String(30)    @title: '회사명';
type Zbzpf01compnm2     : String(30)    @title: '회사명 2BYTE';
type Zbzpf012000500d20  : String(1)     @title: '해외은행 수수료 부담자';
type Zbzpf01active      : String(1)     @title: '활성화';
type Zbzpf01jobgn       : String(1)     @title: '업무 구분';

// Data Type: NUMC(Numeric Text), length: 3
// 숫자만 들어가지만, 앞의 '0(Leading Zone)' 유지
// 숫자만 허용하게 처리
@assert.format: '^[0-9]*$'
type Zbzpf01bankcd3     : String(3)     @title: '은행 코드';                  // NUMC(3)

type Zbzpf01systype     : String(10)    @title: '시스템 타입';
type Zbzpf01name        : String(35)    @title: '이름'; 
type Zbzpf01mark        : String(1)     @title: '로그 기록 여부';
type Zbzpf01gubunwf     : String(1)     @title: '원화/외화구분';
type Zbzpf01sitecd      : String(12)    @title: 'SITECD(업체코드)';
type Zbzpf01custcd      : String(10)    @title: '고객번호';
type Zbzpf01chkname     : String(1)     @title: '계좌성명조회';
type Zbzpf01rplycd      : String(12)    @title: 'reply code';
type Zbzpf01xnotince    : String(1)     @title: '통지성 업체코드';
type Zbzpf01name401     : String(12)    @title: `계좌성명조회 당행 '' : 400 , 'X': 401`;
type Zbzpf01curr        : String(1)     @title: '환율 실시간 조회';
type Zbzpf01xswift      : String(1)     @title: '금결원망, SWIFT 망';
type Zbzpf01payreason   : String(5)     @title: '지급사유코드';
type Zbzpf01nameFeld   : String(30)     @title: '필드이름';
type Zbzpf01inouttyp    : String(2)     @title: '입/출금/취소 구분';
type Zbzpf01pettern     : String(30)    @title: '패턴';
type Zbzpf01postgubn    : String(4)     @title: '거래유형';
type Zbzpf01postgubnt   : String(29)    @title: 'Posting rule명';
type Zbzpf01dzumsk      : String(1)     @title: '특별 G/L지시자';
type Zbzpf01inout2      : String(5)     @title: 'ZBZW00INOUT2';
type Zbzpf01text        : String(29)    @title: '필드이름';