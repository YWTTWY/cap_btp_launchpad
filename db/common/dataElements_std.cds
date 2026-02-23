namespace dataElements.std;

// [Standard Types] SAP Standard Data Elements
type AbpCreationUser           : String(12)     @title: 'Created By';
type AbpCreationTstmpl         : DateTime      @title: 'Created Timestamp'; // ABAP: DEC(21,7)
type AbpLocinstLastChangeUser  : String(12)     @title: 'Local Last Changed By';
type AbpLocinstLastChangeTstmpl : Timestamp     @title: 'Local Last Changed At'; // ABAP: DEC(21,7)
type AbpLastChangeUser         : String(12)     @title: 'Last Changed By';
type AbpLastChangeTstmpl       : Timestamp      @title: 'Last Changed At'; // ABAP: DEC(21,7)

@assert.format: '^[0-9]*$'
type AbapInt4    : String(4);
type AbapBoolean : Boolean;      // ABAP: CHAR(1) (X=True, ''=False)

type AbapChar1   : String(1);
type AbapChar4   : String(4);
type AbapChar10  : String(10);
type AbapChar12  : String(12);
type AbapChar18  : String(18);
type AbapChar20  : String(20);
type AbapChar30  : String(30);
type AbapChar50  : String(50);
type AbapChar70  : String(70);
type AbapChar100  : String(100);
type AbapChar200  : String(200);
@assert.format: '^[0-9]*$'
type AbapNumc4   : String(4);    // NUMC(4)
type AbapTims    : Time;
type AbapDats    : Date;

type AbapClnt    : String(3)     @title: 'client Id 임시'; 

// =============================================================================

type Bukrs       : String(4)     @title: 'Company Code';
type Dzbukr      : String(4)     @title: '지급 회사 코드';
type Tcode       : String(20)    @title: 'Transaction Code';
type Syuname     : String(12)    @title: 'User Name';
type Dzlsch      : String(1)     @title: '지급방법';
type Sysysid     : String(8)     @title: 'System ID';
type Bankn       : String(18)    @title: '은행 계좌 번호';
type Waers       : String(5)     @title: '통화 키';              // ABAP: CUKY 5
type Blart       : String(2)     @title: '문서 유형';
type Kunnr       : String(10)    @title: '고객 번호';
type Hbkid       : String(5)     @title: '주거래은행';  //주거래 은행의 단축 키 - 은행 ID (ex : 신한  , 하나 , 기업 , 국민)
type Hktid       : String(5)     @title: '계정ID';  // 계정 명세 ID - 계좌 식별 ID (ex : 보통 예금 , 저축 예금 , 급여지급용)

type Bschl       : String(2)     @title: '전기 키';
type Hkont       : String(10)    @title: '총계정원장 계정';
type Gsber       : String(4)     @title: '사업 영역';
type Kostl       : String(10)    @title: '코스트 센터';
type Prctr       : String(10)    @title: '손익 센터';
type Bupla       : String(4)     @title: '사업장';
type Mwskz       : String(2)     @title: '부가가치세 코드';
type Aufnr       : String(12)    @title: '오더 번호';
type CoPrznr     : String(12)    @title: 'Partner PC';          // Title 임의 보강
type Lifnr       : String(10)    @title: '공급업체 계정 번호';
type Stgrd       : String(2)     @title: 'Stornogrd';

type Erdat       : Date          @title: '레코드 생성일';
type Aedat       : Date          @title: '최종 변경일';
type Dzterm      : String(4)     @title: '지급 조건 키';

type Laufd       : Date          @title: '프로그램 실행일';  // F110 실행일
type Laufi       : String(6)     @title: '추가 ID';         // 실행 ID , F110 실행 시 ID

type BelnrD      : String(10)        @title: '회계 전표의 전표 번호';
@assert.format: '^[0-9]*$'
type Gjahr       : String(4)        @title: '회계연도';
@assert.format: '^[0-9]*$'
type Buzei       : String(3)        @title: '회계 전표 내 개별 항목 번호';
type DzaldtZhl   : Date          @title: '지급 전표의 전기일';
type Valut       : Date          @title: '기준일';
type Banka       : String(60)    @title: '금융 기관 이름';
type Ubnky       : String(15)    @title: '거래 은행의 은행 키';
type Ubnkl       : String(15)    @title: '거래 은행 번호';
type Dzbnky      : String(15)    @title: '수취인은행키';
type Dzbnkl      : String(15)    @title: '수취인 은행의 은행 번호';
type KoinhFi     : String(60)    @title: '계정 보유자 이름';
type Dznme1      : String(35)    @title: '수취인명';
type Bktxt       : String(25)    @title: '문서 헤더 텍스트';
type Sgtxt       : String(50)    @title: '항목 텍스트';
type Txt20Skat   : String(20)    @title: 'GL 계정 내역';
type IconD       : String(4)     @title: 'Icon ID';

type Dzuonr      : String(18)    @title: ''; //!@#$
/**
 * Domain
 * { H : Hahen , S : Soll }
 */
type Shkzg       : String(1)        @title: ''; //!@#$
type Wrbtr       : Decimal(23,2)    @title: ''; //!@#$
type Dzfbdt      : Date             @title: ''; //!@#$
type Dzbd1t      : Decimal(3)       @title: ''; //!@#$
type Dzbd2t      : Decimal(3)       @title: ''; //!@#$
type Dzbd3t      : Decimal(3)       @title: ''; //!@#$
type Augbl   : String(10)    @title: '반제 전표 번호';