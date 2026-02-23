namespace dataElements;

// =============================================================================
// 국내 펌뱅킹 원화 ZBZPW0... 
// =============================================================================

type Zbzpw01sysid       : String(10)    @title: 'System ID';            // ABAP Type: ZBZPW01SYSID
type Zbzpw01para1       : String(20)    @title: 'Parameters';           // ABAP Type: ZBZPW01PARA1
type Zbzpw01name1       : String(30)    @title: '성 1';                 // ABAP Type: ZBZPW01NAME1
type Zbzpw01parav       : String(100)   @title: '값';                   // ABAP Type: ZBZPW01PARAV
type Zbzpw01compnm      : String(50)    @title: '회사명';               // ABAP Type: ZBZPW01COMPNM CHAR 50
type Zbzpw01trandt      : Date          @title: '거래일자';             // ABAP Type: ZBZPW01TRANDT - DATS 8

@assert.format: '^[0-9]*$'
type Zbzpw01tranno      : String(6)     @title: '거래번호';             // ABAP Type: ZBZPW01TRANNO - NUMC 6
@assert.format: '^[0-9]*$'
type Zbzpw01bankcd      : String(3)     @title: '은행코드';             // ABAP Type: ZBZPW01BANKCD - NUMC 3
@assert.format: '^[0-9]*$'
type Zbzpw01bankcd2      : String(2)     @title: '은행코드';            // ABAP Type: ZBZPW01BANKCD - NUMC 2
type Zbzpw01bankcd3     : String(3)     @title: '은행코드 3자리';       // ABAP Type : ZBZPW01BANKCD3 NUMC 3
type Zbzpw01passtype    : String(10)    @title: 'Pass Type';           // ABAP Type: ZBZPW01PASSTYPE - CHAR 10
type Zbzpw01wrbtr       : Decimal(23,2) @title: '금액';                // ABAP Type: ZBZPW01WRBTR CURR (Length 23, Decimals 2)
type Zbzpw01text        : String(29)    @title: '텍스트필드';          // ABAP Type : ZBZPW01TEXT CHAR 29
type Zbzpw01password    : String(50)    @title: 'Password';            // ABAP Type : ZBZPW01PASSWORD CHAR 50
/**
 * Domain: {W : 원화 , F : 외화 , E : 전자결제 , S : 급여 , V : 가상 계좌 , N : 통지전용 , B : 전자결제}
 */
type Zbzpw01gubun       : String(1)     @title: '원화/외화 구분';       // ABAP Type : ZBZPW01GUBUN CHAR 1
type Zbzpw01sitecd      : String(8)     @title: '업체코드';             // ABAP Type : ZBZPW01SITECD CHAR 8
type Zbzpw01custcd      : String(10)    @title: '고객번호';             // ABAP Type : ZBZPW01CUSTCD CHAR 10
type Zbzpw01rplycd      : String(4)     @title: '응답코드';             // ABAP Type : ZBZPW01RPLYCD CHAR 4
type Zbzpw01seq2        : String(2)     @title: '일련번호';             // ABAP Type : ZBZPW01SEQ2 NUMC 2 

@assert.format: '^[0-9]*$'
type Zbzpw01seq5        : String(5)     @title: '번호 5';                // ABAP Type : ZBZPW01SEQ5 NUMC 2 

type Zbzpw01batchid     : String(20)    @title: 'Batch ID';              // ABAP Type : ZBZPW01BATCHID (배치 ID) - CHAR(20)으로 가정

type Zbzpw01bankAuth    : String(3)     @title: '펌뱅킹 권한';
type Zbzpw01char200     : String(200)   @title: '텍스트(200문자)';
type Zbzpw01ecollstep   : String(1)     @title: '집금 단계';
type Zbzpw01erzet       : Time          @title: '시간';
type Zbzpw01cprog       : String(40)    @title: '호출프로그램';
type Zbzpw01host        : String(20)    @title: 'char20';
type Zbzpw01gubn1       : String(3)     @title: '시재현황 구분1';
type Zbzpw01gubn2       : String(5)     @title: '시재현황 구분2';
type Zbzpw01gubn3       : String(7)     @title: '시재현황 구분3';
type Zbzpw01gubn4       : String(9)     @title: '시재현황 구분4';
type Zbzpw01chkDel      : String(1)     @title: '화면 출력 제외';
type Zbzpw01aezeit      : Time          @title: '변경시간';
type Zbzpw01aeusn       : String(12)    @title: '변경자';
type Zbzpw01transnokey  : String(20)    @title: '거래 KEY';
type Zbzpw01noautopost  : String(1)     @title: 'No Posting';

@assert.format: '^[0-9]*$'
type Zbzpw01postgubn    : String(4)     @title: '거래유형';

type Zbzpw01zumsk       : String(1)     @title: '특별 G/L지시자';
type Zbzpw01newko       : String(17)    @title: '계정';

@assert.format: '^[0-9]*$'
type Zbzpw01sbank       : String(3)     @title: '출금은행';            // NUMC(3)

/**
 * Domain: { 11: '입금', 21: '출금' }
 */
type Zbzpw01inout       : String(2)     @title: '입금/출금 구분';      // 
type Zbzpw01inout2      : String(5)     @title: '';
type Zbzpw01pettern     : String(30)    @title: '패턴';

/**
 * Domain
 * { 1: '실시간 지급', 2: '계좌간이체', 3: '일괄 전자결제', 
 * 4: '급여', 5: '집금', 6: '일괄 지급', 7: '실시간 전자결제',
 * 8: '어음 펌배킹대상아님.' }
 */
type Zbzpw01jobgn       : String(1)     @title: '업무 구분';            // ABAP Type: ZBZPW01JOBGN - CHAR 1 

type Zbzpw01vbankn      : String(18)    @title: '가상계좌번호';
type Zbzpw01memo100     : String(10)    @title: '적요';

@assert.format: '^[0-9]*$'
type Zbzpw01persno      : String(8)     @title: '사원번호';            // NUMC(8)

type Zbzpw01rzawe       : String(1)     @title: '지급 방법';

type Zbzpw01inname      : String(20)     @title: '계좌성명';

@assert.format: '^[0-9]*$'
type Zbzpw01elno        : String(13)     @title: '기안번호';

type Zbzpw01argdt       : Date           @title: '기안일자';


@assert.format: '^[0-9]*$'
type Zbzpw01docuno      : String(6)     @title: '전문번호';             // NUMC(6)  
type Zbzpw01senddt      : Date          @title: '거래일자';             // DATS(8)
type Zbzpw01sbankn      : String(18)     @title: '출금계좌';
type Zbzpw01girocd      : String(7)     @title: '거래점 GIRO 코드';
type Zbzpw01trtype      : String(2)     @title: '거래구분';
type Zbzpw01cashamt      : Decimal(23,2)     @title: '현금성';
type Zbzpw01noteamt      : Decimal(13,2)     @title: '어음,타점권';

type Zbzpw01balancesign      : String(1)     @title: '거래후 잔액부호';
type Zbzpw01balance      : Decimal(23,2)     @title: '거래후 잔액';

type Zbzpw01mannm      : String(12)     @title: '성명';
type Zbzpw01ebnumber      : String(10)     @title: '어음번호';

type Zbzpw01trantm      : Time     @title: '거래시간';

@assert.format: '^[0-9]*$'
type Zbzpw01cancorgno      : String(6)     @title: '원거래일련번호';
type Zbzpw01cancorgdt      : Date          @title: '원거래일자';
type Zbzpw01cmscd      : String(16)     @title: 'CMS 코드';

type Zbzpw01check1amt      : Decimal(13,2)     @title: '자기앞 수표금액';
type Zbzpw01check2amt      : Decimal(13,2)     @title: '가계수표금액';

type Zbzpw01autotrantyp      : String(1)     @title: '자동이체구분';
type Zbzpw01manbankn      : String(18)     @title: '상대계좌번호';
type Zbzpw01cashtyp      : String(2)     @title: '현금구분';
type Zbzpw01notetyp      : String(1)     @title: '어음여부';
type Zbzpw01channel      : String(2)     @title: '채널';

type Zbzpw01weleno      : String(20)     @title: '전자어음번호';

type Zbzpw01name      : String(35)     @title: '성';


type Zbzpw01doccod    : String(4)             @title: '전문구분코드';
type Zbzpw01jobcod    : String(3)             @title: '업무구분코드';
@assert.format: '^[0-9]*$'
type Zbzpw01sendct    : String(1)             @title: '전문송신회수';
type Zbzpw01sendtm    : Time             @title: '전송시간';
type Zbzpw01brplycd   : String(4)             @title: '응답코드';
type Zbzpw01seardt    : Date             @title: '조회일자';
@assert.format: '^[0-9]*$'
type Zbzpw01searno    : String(6)             @title: '조회번호';
type Zbzpw01bdocuno   : String(15)             @title: '은행전문번호';
/**
 * Domain
 * { X : 2차 승인 , 1 : 1차 승인 , P : Pass , '' : 미승인 }
 */
type Zbzpw01confst      : String(1)   @title: '승인 여부';
type Zbzpw01confuname   : String(12)  @title: '승인자';
type Zbzpw01confdt      : Date        @title: '승인일자';
type Zbzpw01conftm      : Time        @title: '승인시간';

type Zbzpw01rejectst    : String(1)   @title: '반려 여부'; //!@#$ 정확한 상태값 필요  ex : X : 반려 , '' : 미반려
type Zbzpw01rejectuname : String(12)  @title: '반려자';
type Zbzpw01rejectdt    : Date        @title: '반려 일자';
type Zbzpw01rejecttm    : Time        @title: '반려 시간';
type Zbzpw01rejectmemo  : String(100) @title: '반려 내용';

type Zbzpw01delok       : String(1)   @title: '삭제 여부'; //!@#$ 삭제 가능 여부인지 , 삭제 여부인지?
type Zbzpw01cancel      : String(1)   @title: '취소 여부'; //!@#$ 취소 가능 여부인지 , 취소 여부인지?
type Zbzpw01sendst      : String(1)   @title: '전송 구분'; //!@#$ 무슨값이 있는지?
type Zbzpw01restst      : String(1)   @title: '이체 결과'; //!@#$ 정확한 상태값 필요  ex : X : 반려 , '' : 미반려

type Zbzpw01empfg       : String(16)  @title: '지급 수취인';
type Zbzpw01vblnr       : String(10)  @title: '지급전표번호';
type Zbzpw01text1       : String(50)  @title: '텍스트';
type Zbzpw01ubhkt       : String(10)  @title: '은행 계정에 대한 G/L 계정 번호';
type Zbzpw01rwbtr       : Decimal(23,2)     @title: '지급액(지급 통화)';
@assert.format: '^[0-9]*$'
type Zbzpw01tbank       : String(3)   @title: '입금은행';
type Zbzpw01tbankn      : String(3)   @title: '항목 텍스트';
type Zbzpw01outtrantxt  : String(20)  @title: '출급거래내역 Text';
type Zbzpw01intrantxt   : String(20)  @title: '입금거래내역 Text';
type Zbzpw01cmscode     : String(16)  @title: 'CMS 코드';

type Zbzpw01agrdt       : Date        @title: '기안일자';
type Zbzpw01rebzg       : String(10)  @title: '송장참조';
type Zbzpw01bankcdC     : String(3)   @title: '은행코드';
type Zbzpw01xcpdd       : String(1)   @title: '개별세트';
type Zbzpw01rbetr       : String(10)  @title: '현지통화 지급액';

type Zbzpw01tranamt   : Decimal(13,2)  @title : '거래금액';
type Zbzpw01postgubnt   : String(29)   @title : 'Posting rule명';
type Zbzpw01amountI   : Decimal(13,2)   @title : '입금 금액';
type Zbzpw01amountO   : Decimal(13,2)   @title : '출금 금액';
type Zbzpw01augdt   : Date   @title : '반제일';
type Zbzpw01stblg   : String(10)   @title : '역분개 전표 번호';
@assert.format: '^[0-9]*$'
type Zbzpw01stjah   : String(4)   @title : '역분개전표 회계연도';