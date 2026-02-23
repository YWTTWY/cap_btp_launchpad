namespace master;

using { managed } from '@sap/cds/common';
using { dataElements.std as DE_STD } from '../common/dataElements_std';
using { dataElements as DE } from '../common/dataElements_f';


@title : 'System'
@odata.draft.enabled
entity ZBZPF01T0001 : managed {
    client        : DE_STD.AbapClnt;
    
    @title : '통신 ID/번호'
    key sysid     : DE.Zbzpf01sysid;
    @title : '4바이트 부호 있는 정수'
    namedelaytime : DE_STD.AbapInt4;
    // ➕ ABAP Dictionary에만 있음 : X_LOG - 로그 저장 여부
}


@title : '펌뱅킹 setting [Variable]'
@odata.draft.enabled
entity ZBZPF01T0005 : managed {
    client          : DE_STD.AbapClnt;

    @title : 'Parameters'
    key parameters1 : DE.Zbzpf01para1;
    @title : 'Parameters'
    key parameters2 : DE.Zbzpf01para1;
    @title : 'Parameters'
    key parameters3 : DE.Zbzpf01para1;
    @title : 'Parameters'
    key parameters4 : DE.Zbzpf01para1;
    @title : 'Parameters'
    key parameters5 : DE.Zbzpf01para1;
    @title : 'Parameters'
    zlow            : DE.Zbzpf01para1;
    @title : 'Parameters'
    zhigh           : DE.Zbzpf01para1;
    @title : '값'
    zvalue          : DE.Zbzpf01parav;
}



@title : '[외화-마스터] 회사별'
@odata.draft.enabled
entity ZBZPF01T0010 : managed {
    client     : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs  : DE_STD.Bukrs;
    @title : '회사명'
    bukrs_t    : DE.Zbzpf01compnm;
    @title : '회사명 2BYTE'
    bukrs_t2   : DE.Zbzpf01compnm2;
    @title : '회사코드 영문명'
    bukrs_e_t  : DE.Zbzpf01compnm;
    @title : '거래처 지급시 1차 승인 제외'
    x_v_1th_ex : DE_STD.AbapChar1;
    @title : '계좌간이체 1차 승인 제외'
    x_i_1th_ex : DE_STD.AbapChar1;
    @title : '해외은행 수수료 부담자'
    in_fifee   : DE.Zbzpf012000500d20;
    @title : '해외은행 수수료 부담자'
    ex_fifee   : DE.Zbzpf012000500d20;
}



@title : '펌뱅킹 권한 CHECK'
@odata.draft.enabled
entity ZBZPF01T0020 : managed {
    client    : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs : DE_STD.Bukrs;
    @title : '트랜잭션 코드'
    key tcode : DE_STD.Tcode;
    @title : '사용자 이름'
    key uname : DE_STD.Syuname;
    @title : '할성화'
    active    : DE.Zbzpf01active;
}



@title : '펌뱅킹 setting [회사코드별&지급방법]'
@odata.draft.enabled
entity ZBZPF01T0025 : managed {
    client  : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs : DE_STD.Bukrs;
    @title : '지급 방법'
    key zlsch : DE_STD.Dzlsch;
    @title : '업무 구분'
    zjobgn    : DE.Zbzpf01jobgn;
    @title : '계좌 필수'
    x_bankn   : DE_STD.AbapChar1;
    @title : '가맹점 필수'
    x_b2b     : DE_STD.AbapChar1;
    @title : '''X'':BNKA은행정보에서 추출,  '''': T0150 에서 추출'
    x_bnka    : DE_STD.AbapChar1;
}


@title: '은행별 마스터'
@odata.draft.enabled
entity ZBZPF01T0030 : managed {
    client : DE_STD.AbapClnt;
    
    @title : '은행코드3자리'
    key bankcd : DE.Zbzpf01bankcd3;
    @title : ''
    type       : DE.Zbzpf01systype;
    @title : '성'
    name       : DE.Zbzpf01name;
    @title : ''
    x_log      : DE.Zbzpf01mark;
}


@title: '펌뱅킹 업체번호'
@odata.draft.enabled
entity ZBZPF01T0050 : managed {
    client      : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs   : DE_STD.Bukrs;
    @title : 'SAP 시스템 이름'
    key sysid   : DE_STD.Sysysid;
    @title : '원화/외화구분'
    key gubun   : DE.Zbzpf01gubunwf;
    @title : '은행코드3자리'
    key bankcd  : DE.Zbzpf01bankcd3;
    @title : 'SITECD(업체코드)'
    key sitecd  : DE.Zbzpf01sitecd;
    @title : '고객번호'
    custcd      : DE.Zbzpf01custcd;
    @title : '은행 계좌 번호'
    zbankn      : DE_STD.Bankn;
    @title : '계좌성명조회'
    chk_name    : DE.Zbzpf01chkname;
    @title : 'reply code'
    rplycd      : DE.Zbzpf01rplycd;
    @title : '통지성 업체코드(X,'')'
    chk_notince : DE.Zbzpf01xnotince;
    @title : '계좌성명조회 당행 '''' : 400 , ''X'': 401'
    x_name401   : DE.Zbzpf01name401;
    @title : '환율 실시간 조회'
    x_currency  : DE.Zbzpf01curr;
    @title : '금결원망(''X''), SWIFT 망('''')'
    x_swift     : DE.Zbzpf01xswift;
}

@title: '외화 지급사유코드'
@odata.draft.enabled
entity ZBZPF01T0060 : managed {
    client      : DE_STD.AbapClnt;
    
    @title : '지급사유코드'
    key payreason : DE.Zbzpf01payreason;
    @title : '필드이름'
    payreason_t   : DE.Zbzpf01nameFeld;
}


@title: '환율 마스터'
@odata.draft.enabled
entity ZBZPF01T0061 : managed {
    client    : DE_STD.AbapClnt;

    @title : '통화 키'
    key waers : DE_STD.Waers;
}

@title: '외화 지급유형별 지급사유코드'
@odata.draft.enabled
entity ZBZPF01T0070 : managed {
    client    : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs : DE_STD.Bukrs;
    @title : '문서 유형'
    key blart : DE_STD.Blart;
    @title : '지급사유코드'
    payreason : DE.Zbzpf01payreason;
}

@title : '은행별 응답(수신)코드 테이블'
@odata.draft.enabled
entity ZBZPF01T0080 : managed {
    client      : DE_STD.AbapClnt;
    
    @title : '은행코드3자리'
    key bankcd  : DE.Zbzpf01bankcd3;
    @title : 'reply code'
    key rplycd  : DE.Zbzpf01rplycd;
    @title : '응답내역'
    rplycd_t    : DE_STD.AbapChar70;
}


@title: '펌뱅킹 setting [입금인명 패턴]'
@odata.draft.enabled
entity ZBZPF01T0081 : managed {
    client   : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs    : DE_STD.Bukrs;
    @title : '입/출금/취소 구분'
    key zinout   : DE.Zbzpf01inouttyp;
    @title : '패턴'
    key zname    : DE.Zbzpf01pettern;
    @title : 'Posting rule'
    postgubn : DE.Zbzpf01postgubn;
    @title : '고객 번호'
    kunnr    : DE_STD.Kunnr;
}

@title: '펌뱅킹 setting [출금 적요 세팅]'
@odata.draft.enabled
entity ZBZPF01T0082 : managed {
    client : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs  : DE_STD.Bukrs;
    @title : '은행코드3자리'
    key bankcd : DE.Zbzpf01bankcd3;
    @title : '업무 구분'
    key gubn   : DE.Zbzpf01jobgn;
    @title : '적요'
    text       : DE_STD.AbapChar20;
    @title : '입금자명'
    name       : DE_STD.AbapChar20;
}

@title: '펌뱅킹 setting [계좌별 패턴]'
@odata.draft.enabled
entity ZBZPF01T0083 : managed {
    client   : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs    : DE_STD.Bukrs;
    @title : 'ZBZW00INOUT2'
    key zinout   : DE.Zbzpf01inout2;
    @title : '주거래 은행의 단축 키'
    key hbkid    : DE_STD.Hbkid;
    @title : '계정 명세 ID'
    key hktid    : DE_STD.Hktid;
    @title : '거래유형'
    key postgubn : DE.Zbzpf01postgubn;
}

@title: '계좌관리'
@odata.draft.enabled
entity ZBZPF01T0090 : managed {
    client  : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs : DE_STD.Bukrs;
    @title : '주거래 은행의 단축 키'
    key hbkid : DE_STD.Hbkid;
    @title : '계정 명세 ID'
    key hktid : DE_STD.Hktid;
    @title : '가수금대상체크'
    chk_in    : DE_STD.AbapChar1;
    @title : '출금대상체크'
    chk_out   : DE_STD.AbapChar1;
}

@title: '펌뱅킹 setting [POSTING RULE]'
@odata.draft.enabled
entity ZBZPF01T0091 : managed {
    client      : DE_STD.AbapClnt;
    
    @title : '회사 코드'
    key bukrs   : DE_STD.Bukrs;
    @title : 'Posting rule'
    key postgubn : DE.Zbzpf01postgubn;
    // ⚠️ ABAP Dictionary에 없는 필드
    key waers   : DE_STD.Waers;
    @title : 'Posting rule명'
    text        : DE.Zbzpf01postgubnt;
    @title : 'Posting  여부'
    postyn      : DE_STD.AbapChar1;
    @title : '문서 유형'
    blart       : DE_STD.Blart;
    
    // S (Debit)
    @title : '전기 키'
    bschl_s     : DE_STD.Bschl;
    @title : '총계정원장 계정'
    hkont_s     : DE_STD.Hkont;
    @title : '대상 특별 G/L 지시자'
    zumsk_s     : DE.Zbzpf01dzumsk;
    @title : '사업 영역'
    gsber_s     : DE_STD.Gsber;
    @title : '코스트 센터'
    kostl_s     : DE_STD.Kostl;
    @title : '손익 센터'
    prctr_s     : DE_STD.Prctr;
    @title : '사업장'
    bupla_s     : DE_STD.Bupla;
    @title : '부가가치세 코드'
    mwskz_s     : DE_STD.Mwskz;
    @title : '오더 번호'
    aufnr_s     : DE_STD.Aufnr;
    @title : '비즈니스 프로세스'
    prznr_s     : DE_STD.CoPrznr;
    
    // H (Credit)
    @title : '전기 키'
    bschl_h     : DE_STD.Bschl;
    @title : '총계정원장 계정'
    hkont_h     : DE_STD.Hkont;
    @title : '대상 특별 G/L 지시자'
    zumsk_h     : DE.Zbzpf01dzumsk;
    @title : '사업 영역'
    gsber_h     : DE_STD.Gsber;
    @title : '코스트 센터'
    kostl_h     : DE_STD.Kostl;
    @title : '손익 센터'
    prctr_h     : DE_STD.Prctr;
    @title : '사업장'
    bupla_h     : DE_STD.Bupla;
    @title : '부가가치세 코드'
    mwskz_h     : DE_STD.Mwskz;
    @title : '오더 번호'
    aufnr_h     : DE_STD.Aufnr;
    @title : '비즈니스 프로세스'
    prznr_h     : DE_STD.CoPrznr;

    // SF (Debit Future/Fee?)
    @title : '전기 키'
    bschl_sf    : DE_STD.Bschl;
    @title : '총계정원장 계정'
    hkont_sf    : DE_STD.Hkont;
    @title : '대상 특별 G/L 지시자'
    zumsk_sf    : DE.Zbzpf01dzumsk;
    @title : '사업 영역'
    gsber_sf    : DE_STD.Gsber;
    @title : '코스트 센터'
    kostl_sf    : DE_STD.Kostl;
    @title : '손익 센터'
    prctr_sf    : DE_STD.Prctr;
    @title : '사업장'
    bupla_sf    : DE_STD.Bupla;
    @title : '부가가치세 코드'
    mwskz_sf    : DE_STD.Mwskz;
    @title : '오더 번호'
    aufnr_sf    : DE_STD.Aufnr;
    @title : '비즈니스 프로세스'
    prznr_sf    : DE_STD.CoPrznr;

    // HF (Credit Future/Fee?)
    @title : '전기 키'
    bschl_hf    : DE_STD.Bschl;
    @title : '총계정원장 계정'
    hkont_hf    : DE_STD.Hkont;
    @title : '대상 특별 G/L 지시자'
    zumsk_hf    : DE.Zbzpf01dzumsk;
    @title : '사업 영역'
    gsber_hf    : DE_STD.Gsber;
    @title : '코스트 센터'
    kostl_hf    : DE_STD.Kostl;
    @title : '손익 센터'
    prctr_hf    : DE_STD.Prctr;
    @title : '사업장'
    bupla_hf    : DE_STD.Bupla;
    @title : '부가가치세 코드'
    mwskz_hf    : DE_STD.Mwskz;
    @title : '오더 번호'
    aufnr_hf    : DE_STD.Aufnr;
    @title : '비즈니스 프로세스'
    prznr_hf    : DE_STD.CoPrznr;
    
    @title : '고객 번호'
    kunnr       : DE_STD.Kunnr;
    
    @title : '공급업체 계정 번호'
    lifnr       : DE_STD.Lifnr;
}


@title: '펌뱅킹 setting [POSTING RULE]'
@odata.draft.enabled
entity ZBZPF01T0092 : managed {
    client      : DE_STD.AbapClnt;
    
    @title : 'Posting rule'
    key postgubn : DE.Zbzpf01postgubn;
    @title : '텍스트필드'
    text        : DE.Zbzpf01text;
}