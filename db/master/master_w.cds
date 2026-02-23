namespace master;

using { managed } from '@sap/cds/common';
using { dataElements.std as DE_STD } from '../common/dataElements_std';
using { dataElements as DE } from '../common/dataElements_w';


// [Table] ZBZPW01T0001 (시스템 설정 정보)
@title: 'System 설정 정보'
@odata.draft.enabled
entity ZBZPW01T0001 : managed {

  // 임시로 key값 해제
  client : DE_STD.AbapClnt;
  // 임시로 key값 해제
  @title: 'System ID (통신 ID)/번호'
  key sysid     : DE.Zbzpw01sysid;
  @title: 'namedelaytime'
  namedelaytime : DE_STD.AbapInt4;
  @title: '암호화 여부'
  x_encryption  : DE_STD.AbapBoolean;
  @title: '계좌번호 앞 5자리 제외 여부'
  x_bankn5byte  : DE_STD.AbapBoolean;
  @title: 'BKREF 추가 여부'
  x_banknbkref  : DE_STD.AbapBoolean;
  @title: '비밀번호 사용 여부('' = 미사용 / `1` = SAP PW / `2` = CBO PW)'
  x_password    : DE_STD.AbapChar1;
  @title: '잔액 조회 후 지급 여부'
  x_balance_chk : DE_STD.AbapBoolean;

}

// [Table] ZBZPW01T0004 (펌뱅킹 setting [Variable])
@title: '펌뱅킹 setting [Variable]'
@odata.draft.enabled
entity ZBZPW01T0004 : managed {

    client : DE_STD.AbapClnt;
    @title: 'Parameters'
    key parameters1 : DE.Zbzpw01para1;

    @title: '성'
    parameters1_t   : DE.Zbzpw01name1;

}

// [Table] ZBZPW01T0005 (펌뱅킹 setting [Variable])
@title: '펌뱅킹 setting [Variable]'
@odata.draft.enabled
entity ZBZPW01T0005 : managed {

    client : DE_STD.AbapClnt;
    @title: 'Parameters 1'
    key parameters1 : DE.Zbzpw01para1;
    @title: 'Parameters 2'
    key parameters2 : DE.Zbzpw01para1;
    @title: 'Parameters 3'
    key parameters3 : DE.Zbzpw01para1;
    @title: 'Parameters 4'
    key parameters4 : DE.Zbzpw01para1;
    @title: 'Parameters 5'
    key parameters5 : DE.Zbzpw01para1;

    @title: 'Parameters'
    zlow            : DE.Zbzpw01para1;    
    @title: 'Parameters'
    zhigh           : DE.Zbzpw01para1;
    @title: '값'
    zvalue          : DE.Zbzpw01parav;

}

// [Table] ZBZPW01T0006 (펌뱅킹 setting [Variable])
@title: '펌뱅킹 setting [Variable]'
@odata.draft.enabled
entity ZBZPW01T0006 : managed {

    client : DE_STD.AbapClnt;

    @title: 'Parameters 1'
    key parameters1 : DE.Zbzpw01para1;
    @title: 'Parameters 2'
    key parameters2 : DE.Zbzpw01para1;
    @title: 'Parameters 3'
    key parameters3 : DE.Zbzpw01para1;
    @title: 'Parameters 4'
    key parameters4 : DE.Zbzpw01para1;
    @title: 'Parameters 5'
    key parameters5 : DE.Zbzpw01para1;

    @title: 'Parameters'
    zlow            : DE.Zbzpw01para1;   
    @title: 'Parameters'
    zhigh           : DE.Zbzpw01para1;
    @title: '값'
    zvalue          : DE.Zbzpw01parav;

}

// [Table] ZBZPW01T0010 (펌뱅킹 setting [System])
@title: '펌뱅킹 setting [System]'
@odata.draft.enabled
entity ZBZPW01T0010 : managed { 

    client          : DE_STD.AbapClnt;
 
    @title: 'System ID (통신 ID)/번호'
    key sysid       : DE.Zbzpw01sysid; 
    @title: 'DESTINATION 원화'
    dest_name_w     : DE_STD.AbapChar50;
    @title: 'DESTINATION 외화'
    dest_name_f     : DE_STD.AbapChar50;
    @title: 'DESTINATION 배치(일괄)'
    dest_name_b     : DE_STD.AbapChar50;
    @title: 'DESTINATION H2H'
    dest_name_h2h   : DE_STD.AbapChar50;
    @title: '계좌성명조회  법인 상관 없이 조회 기능 여부'
    x_name_all      : DE_STD.AbapBoolean;
    @title: '승인단계'
    approve_level   : DE_STD.AbapInt4;
    @title: '계좌간이체 승인단계'
    approve_level_i : DE_STD.AbapInt4;
    @title: '일괄지급 승인단계'
    approve_level_b : DE_STD.AbapInt4;
    @title: '급여 승인단계'
    approve_level_s : DE_STD.AbapInt4;
    @title: '역분개 또는 역분개 전기의 사유'
    stgrd           : DE_STD.Stgrd;

}

// [Table] ZBZPW01T0020 (펌뱅킹 setting [회사코드별])
@title: '펌뱅킹 setting [회사코드별]'
@odata.draft.enabled
entity ZBZPW01T0020 : managed {
    client           : DE_STD.AbapClnt;

    @title: '회사 코드'
    key bukrs        : DE_STD.Bukrs;

    @title: '회사명'
    bukrs_t          : DE.Zbzpw01compnm;

    @title: '가상계좌 수취 사용 여부'
    x_vbankn         : DE_STD.AbapBoolean;

    @title: '거래처 지급시 1차 승인 제외 여부'
    x_v_1th_ex       : DE_STD.AbapBoolean;

    @title: '급여 지급시 1차 승인 제외 여부'
    x_s_1th_ex       : DE_STD.AbapBoolean;

    @title: '어음발행 1차 승인 제외 여부'
    x_b_1th_ex       : DE_STD.AbapBoolean;

    @title: '계좌간이체 1차 승인 제외 여부'
    x_i_1th_ex       : DE_STD.AbapBoolean;

    @title: 'MMT 1차 승인제외 여부'
    x_m_1th_ex       : DE_STD.AbapBoolean;

    @title: '가상계좌 매핑 안된 가상계좌 입금시 입금 가능 여부'
    x_virtual_no_map : DE_STD.AbapBoolean;

    @title: '거래일자'
    mmt_trandt       : DE.Zbzpw01trandt;

    @title: '거래번호'
    mmt_tranno       : DE.Zbzpw01tranno;

}

// [Table] ZBZPW01T0025 (펌뱅킹 setting [회사코드별&지급방법])
@title: '펌뱅킹 setting [회사코드별&지급방법]'
@odata.draft.enabled
entity ZBZPW01T0025 : managed {

    client      : DE_STD.AbapClnt;

    @title: '회사 코드'
    key bukrs   : DE_STD.Bukrs;

    @title: '지급 방법'
    key zlsch   : DE_STD.Dzlsch;

    @title: '업무 구분'
    zjobgn      : DE.Zbzpw01jobgn;

    @title: '계좌 필수 여부'
    x_bankn     : DE_STD.AbapBoolean;

    @title: '가맹점 필수 여부'
    x_b2b       : DE_STD.AbapBoolean;

    @title: '거액 이체 여부'
    x_big       : DE_STD.AbapBoolean;

}

// [Table] ZBZPW01T0030 (펌뱅킹 setting [은행별])
@title: '펌뱅킹 setting [은행별]'
@odata.draft.enabled
entity ZBZPW01T0030 : managed {

    client      : DE_STD.AbapClnt;

    @title: '은행코드'
    key bankcd  : DE.Zbzpw01bankcd;

    @title: '성'
    name        : DE.Zbzpw01name1;

}

// [Table] ZBZPW01T0031 (펌뱅킹 setting [회사코드별 통화별 1차 승인 패스])
@title: '펌뱅킹 setting [회사코드별 통화별 1차 승인 패스]'
@odata.draft.enabled
entity ZBZPW01T0031 : managed {

    client       : DE_STD.AbapClnt;

    @title: '회사명'
    key bukrs    : DE_STD.Bukrs;

    @title: '통화키'
    @Semantics.currencyCode // Fiori UI에서 해당 칼럼을 통화키로 인식하도록 하는 설정
    key waers    : DE_STD.Waers;

    @title: 'Pass Type'
    key passtype : DE.Zbzpw01passtype;

    @title: '전표통화금액'
    @Semantics.amount.currencyCode: 'waers' // Fiori UI 관련 설정- 해당 칼럼을 지정한 통화키의 금액으로 인식
    limitamt     : DE.Zbzpw01wrbtr;

    @title: '단일 문자 플래그'
    zeq          : DE_STD.AbapChar1;

    @title: '문자 필드(길이: 10)'
    type         : DE_STD.AbapChar10;

    @title: '텍스트필드'
    text         : DE.Zbzpw01text;

}

// [Table] ZBZPW01T0040 (사용자별 비밀번호)
// !@#$ EMAIL : RAP(아이리스 기준)에는 EMAIL 칼럼이 없지만 GUI(PCE)에는 있는 상태 - 현재 RAP 기준으로 하기 때문에 추후 논의 후 정의 
@title: '사용자별 비밀번호'
@odata.draft.enabled
entity ZBZPW01T0040 : managed {

    client   : DE_STD.AbapClnt;

    @title: '사용자 이름'
    key uname : DE_STD.Syuname;

    @title: 'Password'
    password : DE.Zbzpw01password;

}

// [Table] ZBZPW01T0041 (회사코드별 사용자) // 
// !@#$ 해당 테이블은 GUI(PCE)에는 없는 테이블이나 RAP에선 펌배킹 권한 설정 위해 테이블 생성
@title: '회사코드별 사용자'
@odata.draft.enabled
entity ZBZPW01T0041 : managed {

    client : DE_STD.AbapClnt;

    @title: '회사 코드'
    key bukrs  : DE_STD.Bukrs;

    @title: '사용자 이름'
    key uname  : DE_STD.Syuname;

}

// [Table] ZBZPW01T0045 (펌뱅킹 setting [가상계좌 모계좌])
@title: '펌뱅킹 setting [가상계좌 모계좌]'
@odata.draft.enabled
entity ZBZPW01T0045 : managed {

    client : DE_STD.AbapClnt;

    @title: '회사 코드'
    key bukrs : DE_STD.Bukrs; 

    @title: '주거래 은행의 단축키'
    key hbkid : DE_STD.Hbkid;

    @title: '계정 명세 ID'
    key hktid : DE_STD.Hktid;

}

// [Table] ZBZPW01T0050 (펌뱅킹 setting [업체코드 별])
@title: '펌뱅킹 setting [업체코드 별]'
@odata.draft.enabled
entity ZBZPW01T0050 : managed {

    client      : DE_STD.AbapClnt;
    sysid       : DE_STD.Sysysid; 

    @title: '회사 코드'
    key bukrs   : DE_STD.Bukrs;

    @title: '원화/외화 구분'
    key gubun   : DE.Zbzpw01gubun;

    @title: '은행코드 3자리'
    key bankcd  : DE.Zbzpw01bankcd3;

    @title: '업체코드'
    key sitecd  : DE.Zbzpw01sitecd;

    @title: '고객번호'
    custcd      : DE.Zbzpw01custcd;

    @title: '은행 계좌 번호'
    zbankn      : DE_STD.Bankn;

    @title: '응답코드'
    rplycd      : DE.Zbzpw01rplycd;

    @title: '응답코드'
    rplycd_nor  : DE.Zbzpw01rplycd;

    @title: '성명조회 여부'
    chk_name    : DE_STD.AbapBoolean;

    @title: '통지여부'
    chk_notice  : DE_STD.AbapBoolean;

    @title: '개시 대상 아님 여부'
    chk_no_open : DE_STD.AbapBoolean;

}

// [Table] ZBZPW01T0051 (펌뱅킹 setting [은행 업체코드 지정])
@title: '펌뱅킹 setting [은행 업체코드 지정]'
@odata.draft.enabled
entity ZBZPW01T0051 : managed {

    client : DE_STD.AbapClnt;

    @title: '회사 코드'
    key bukrs  : DE_STD.Bukrs;

    @title: '주거래 은행의 단축키'
    key hbkid  : DE_STD.Hbkid;

    @title: '업체코드'
    sitecd     : DE.Zbzpw01sitecd;

}

// [Table] ZBZPW01T0052 (원화 관리자 메뉴/마스터(배치 업체코드 매핑))
@title: '원화 관리자 메뉴/마스터(배치 업체코드 매핑)'
@odata.draft.enabled
entity ZBZPW01T0052 : managed {

    client  : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;      
    @title: '주거래 은행의 단축키'
    key hbkid   : DE_STD.Hbkid;      
    @title: 'SEQ NUMC 2'
    key zseq    : DE.Zbzpw01seq2;    

    @title: '업체코드'
    sitecd      : DE.Zbzpw01sitecd;  
    @title: 'Batch ID'
    batchid     : DE.Zbzpw01batchid; 

}

// [Table] ZBZPW01T0055 (SC은행 SAFECARD)
@title: 'SC은행 SAFECARD'
@odata.draft.enabled
entity ZBZPW01T0055 : managed { 

    client  : DE_STD.AbapClnt;

    @title: 'Company Code'
    key bukrs   : DE_STD.Bukrs;     
    @title: '원화/외화 구분'
    key gubun   : DE.Zbzpw01gubun;   
    @title: '번호 5'
    key zno     : DE.Zbzpw01seq5;

    //정의되지 않은 범위 (패치 레벨에 사용될 수 있음)
    @title: '문자 4자리'
    number4     : DE_STD.AbapChar4;

}

@title : '펌뱅킹 setting [전자결제]'
@odata.draft.enabled
entity ZBZPW01T0060 : managed {
    client      : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    //이 지급에 대한 지급방법
    @title: '지급 방법'
    key rzawe   : DE.Zbzpw01rzawe;
    @title: '출금은행'
    key bankcd  : DE.Zbzpw01sbank;
    
    //(우리은행-B2B , 하나은행 - 구매론)
    @title: '업체코드'
    comp_no     : DE_STD.AbapChar12;
    //(하나은행-구매론)
    @title: '가맹점'
    our_regno   : DE_STD.AbapChar20;
    //(우리은행 B2B 출금계좌)
    @title: '출금계좌'
    bankn       : DE_STD.AbapChar18;
}

@title : '펌뱅킹 setting[급여 계좌]'
@odata.draft.enabled
entity ZBZPW01T0061 : managed {
    client          : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs       : DE_STD.Bukrs;
    @title: '사업 영역'
    key gsber       : DE_STD.Gsber;
    
    @title: '주거래 은행의 단축키'
    hbkid           : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    hktid           : DE_STD.Hktid;
    @title: '1차 승인자 데이터 숨김 여부'
    x_1th_data_ex   : DE_STD.AbapBoolean;
    @title: '2차 승인자 데이터 숨김 여부'
    x_2th_data_ex   : DE_STD.AbapBoolean;
}

@title : '펌뱅킹 setting[전자받을 어음 만기 고객 수수료]'
@odata.draft.enabled
entity ZBZPW01T0062 : managed {
    client      : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '고객번호'
    key kunnr   : DE_STD.Kunnr;
    
    @title: '전표통화금액'
    k_fee       : DE.Zbzpw01wrbtr;
    @title: '통화 키'
    waers       : DE_STD.Waers;
    @title: '사용 여부'
    chk_del     : DE_STD.AbapBoolean;
}



@title : '가상계좌 마스터'
@odata.draft.enabled
entity ZBZPW01T0070 : managed {
    client  : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '주거래 은행의 단축키'
    key hbkid   : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid   : DE_STD.Hktid;
    @title: '가상계좌번호'
    key vbankn  : DE.Zbzpw01vbankn;
    
    @title: '은행코드 3자리'
    bankcd      : DE.Zbzpw01bankcd3;
    @title: '통화 키'
    waers       : DE_STD.Waers;
    @title: '사용여부'
    chk_use     : DE_STD.AbapBoolean;
    @title: '폐기여부'
    chk_die     : DE_STD.AbapBoolean;
}

@title : '가상계좌 배부'
@odata.draft.enabled
entity ZBZPW01T0071 : managed {
    client  : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '주거래 은행의 단축키'
    key hbkid   : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid   : DE_STD.Hktid;
    @title: '가상계좌번호'
    key vbankn  : DE.Zbzpw01vbankn;
    
    @title: '고객 번호'
    kunnr       : DE_STD.Kunnr;
    @title: '지급 조건 키'
    zterm       : DE_STD.Dzterm;
    @title: '총계정원장 계정'
    hkont       : DE_STD.Hkont;
    @title: '적요'
    memo        : DE.Zbzpw01memo100;
    @title: '사원 번호'
    pernr       : DE.Zbzpw01persno;
}

@title : '가상계좌 History'
@odata.draft.enabled
entity ZBZPW01T0072 : managed {
    client  : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '주거래 은행의 단축키'
    key hbkid   : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid   : DE_STD.Hktid;
    @title: '가상계좌번호'
    key vbankn  : DE.Zbzpw01vbankn;
    @title: '고객 번호'
    key kunnr   : DE_STD.Kunnr;
    @title: '번호 5'
    key seq     : DE.Zbzpw01seq5;
    
    @title: '지급 조건 키'
    zterm       : DE_STD.Dzterm;
    @title: '총계정원장 계정'
    hkont       : DE_STD.Hkont;
    @title: '적요'
    memo        : DE.Zbzpw01memo100;
    @title: '사원 번호'
    pernr       : DE.Zbzpw01persno;
}




@title : '펌뱅킹 setting [은행별 응답(수신)코드]'
@odata.draft.enabled
entity ZBZPW01T0080 : managed {
    client      : DE_STD.AbapClnt;

    @title: '회사코드'
    key bankcd  : DE.Zbzpw01sbank;
    @title: '출금 은행'
    key rplycd  : DE.Zbzpw01rplycd;

    @title: '응답 내역'
    rplycd_t    : DE_STD.AbapChar70;
}

@title : '펌뱅킹 setting [입금인명 패턴]'
@odata.draft.enabled
entity ZBZPW01T0081 : managed {
    client      : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '입금/출금 구분'
    key zinout  : DE.Zbzpw01inout;
    @title: '패턴'
    key zname   : DE.Zbzpw01pettern;

    @title: '거래 유형'
    postgubn    : DE.Zbzpw01postgubn;
    @title: '고객 번호'
    kunnr       : DE_STD.Kunnr;
}

@title : '펌뱅킹 setting [출금 적요 세팅]'
@odata.draft.enabled
entity ZBZPW01T0082 : managed {
    client      : DE_STD.AbapClnt;
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '은행코드'
    key bankcd  : DE.Zbzpw01bankcd;
    @title: '업무 구분'
    key gubn    : DE.Zbzpw01jobgn;

    @title: '적요'
    text        : DE_STD.AbapChar20;
    @title: '입금자명'
    name        : DE_STD.AbapChar20;
    //X : 출금거래내역(적요) , '' : 출금거래내역(입금자명)
    @title: '적요 , 입금자명 구분'
    x_out_text  : DE_STD.AbapBoolean;
    @title: '전문 적요 사용 여부'
    x_out_using : DE_STD.AbapBoolean;
    @title: '전문 입금자명 사용여부'
    x_in_using  : DE_STD.AbapBoolean;
}

@title : '펌뱅킹 setting [계좌별 패턴]'
@odata.draft.enabled
entity ZBZPW01T0083 : managed {
    client      : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: ''
    key zinout  : DE.Zbzpw01inout2;
    @title: '주거래 은행의 단축키'
    key hbkid   : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid   : DE_STD.Hktid;
    
    @title: '거래유형'
    postgubn    : DE.Zbzpw01postgubn;
}


@title : '거래Key'
@odata.draft.enabled
entity ZBZPW01T0089 : managed {
    client          : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs       : DE_STD.Bukrs;
    @title: '거래 키'
    key transnokey  : DE.Zbzpw01transnokey;
}

@title : '펌뱅킹 setting [계좌마스터]'
@odata.draft.enabled
entity ZBZPW01T0090 : managed {
    client          : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs       : DE_STD.Bukrs;
    @title: '주거래 은행의 단축키'
    key hbkid       : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid       : DE_STD.Hktid;

    @title: '입출금 거래내역 수기 업로드 여부'
    x_inout_manual  : DE_STD.AbapBoolean;
    @title: '계좌간이체 - 출금계좌 체크'
    chk_tr_out      : DE_STD.AbapBoolean;
    @title: '계좌간이체 - 입금계좌 체크'
    chk_tr_in       : DE_STD.AbapBoolean;
    @title: '가수금계좌(입금계좌) 체크'
    chk_in          : DE_STD.AbapBoolean;
    @title: '가수급금계좌 체크'
    chk_out_d       : DE_STD.AbapBoolean;
    @title: 'No Posting'
    chk_no_autopost : DE.Zbzpw01noautopost;
    @title: 'MMT 계좌'
    chk_mmt         : DE_STD.AbapBoolean;
    @title: '거래일자'
    mmt_trandt      : DE.Zbzpw01trandt;
    @title: '거래번호'
    mmt_tranno      : DE.Zbzpw01tranno;
    @title: '혜지일자'
    outdate         : DE_STD.AbapDats;
    @title: 'AR 입금전표용'
    chk_ar          : DE_STD.AbapBoolean;
    @title: '고객 번호'
    ar_kunnr        : DE_STD.Kunnr;
    @title: '사업 영역'
    gsber           : DE_STD.Gsber;
}

@title : '펌뱅킹 setting [POSTING RULE]'
@odata.draft.enabled
entity ZBZPW01T0091 : managed {

    client      : DE_STD.AbapClnt; 

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;

    @title: '거래유형'
    key postgubn: DE.Zbzpw01postgubn;

    @title: '텍스트필드'
    text        : DE.Zbzpw01text;

    @title: 'POSTING 여부'
    postyn      : DE_STD.AbapChar1;

    @title: '문서 유형'
    blart       : DE_STD.Blart;

    // =========================================================================
    // S
    // =========================================================================
    @title: '전기 키'
    bschl_s     : DE_STD.Bschl;
    @title: '총계정원장 계정'
    hkont_s     : DE_STD.Hkont;
    @title: '대상 특별 G/L 지시자'
    zumsk_s     : DE.Zbzpw01zumsk;
    @title: '사업 영역'
    gsber_s     : DE_STD.Gsber;
    @title: '코스트 센터'
    kostl_s     : DE_STD.Kostl;
    @title: '손익 센터'
    prctr_s     : DE_STD.Prctr;
    @title: '사업장'
    bupla_s     : DE_STD.Bupla;
    @title: '부가가치세 코드'
    mwskz_s     : DE_STD.Mwskz;
    @title: '오더 번호'
    aufnr_s     : DE_STD.Aufnr;
    @title: '비즈니스 프로세스'
    prznr_s     : DE_STD.CoPrznr;

    // =========================================================================
    // H
    // =========================================================================
    @title: '전기 키'
    bschl_h     : DE_STD.Bschl;
    @title: '총계정원장 계정'
    hkont_h     : DE_STD.Hkont;
    @title: '대상 특별 G/L 지시자'
    zumsk_h     : DE.Zbzpw01zumsk;
    @title: '사업 영역'
    gsber_h     : DE_STD.Gsber;
    @title: '코스트 센터'
    kostl_h     : DE_STD.Kostl;
    @title: '손익 센터'
    prctr_h     : DE_STD.Prctr;
    @title: '사업장'
    bupla_h     : DE_STD.Bupla;
    @title: '부가가치세 코드'
    mwskz_h     : DE_STD.Mwskz;
    @title: '오더 번호'
    aufnr_h     : DE_STD.Aufnr;
    @title: '비즈니스 프로세스'
    prznr_h     : DE_STD.CoPrznr;

    // =========================================================================
    // S2
    // =========================================================================
    @title: '전기 키'
    bschl_s2    : DE_STD.Bschl;
    @title: '다음 개별항목의 계정 또는 매치코드'
    newko_s2    : DE.Zbzpw01newko;
    @title: '총계정원장 계정'
    hkont_s2    : DE_STD.Hkont;
    @title: '특별 G/L 지시자'
    zumsk_s2    : DE.Zbzpw01zumsk;
    @title: '사업 영역'
    gsber_s2    : DE_STD.Gsber;
    @title: '코스트 센터'
    kostl_s2    : DE_STD.Kostl;
    @title: '손익 센터'
    prctr_s2    : DE_STD.Prctr;
    @title: '사업장'
    bupla_s2    : DE_STD.Bupla;
    @title: '부가가치세 코드'
    mwskz_s2    : DE_STD.Mwskz;
    @title: '오더 번호'
    aufnr_s2    : DE_STD.Aufnr;
    @title: '비즈니스 프로세스'
    prznr_s2    : DE_STD.CoPrznr;

    // =========================================================================
    // H2
    // =========================================================================
    @title: '전기 키'
    bschl_h2    : DE_STD.Bschl;
    @title: '총계정원장 계정'
    hkont_h2    : DE_STD.Hkont;
    @title: '특별 G/L 지시자'
    zumsk_h2    : DE.Zbzpw01zumsk;
    @title: '사업 영역'
    gsber_h2    : DE_STD.Gsber;
    @title: '코스트 센터'
    kostl_h2    : DE_STD.Kostl;
    @title: '손익 센터'
    prctr_h2    : DE_STD.Prctr;
    @title: '사업장'
    bupla_h2    : DE_STD.Bupla;
    @title: '부가가치세 코드'
    mwskz_h2    : DE_STD.Mwskz;
    @title: '오더 번호'
    aufnr_h2    : DE_STD.Aufnr;
    @title: '비즈니스 프로세스'
    prznr_h2    : DE_STD.CoPrznr;

    // =========================================================================
    // S3
    // =========================================================================
    @title: '전기 키'
    bschl_s3    : DE_STD.Bschl;
    @title: '총계정원장 계정'
    hkont_s3    : DE_STD.Hkont;
    @title: '특별 G/L 지시자'
    zumsk_s3    : DE.Zbzpw01zumsk;
    @title: '사업 영역'
    gsber_s3    : DE_STD.Gsber;
    @title: '코스트 센터'
    kostl_s3    : DE_STD.Kostl;
    @title: '손익 센터'
    prctr_s3    : DE_STD.Prctr;
    @title: '사업장'
    bupla_s3    : DE_STD.Bupla;
    @title: '부가가치세 코드'
    mwskz_s3    : DE_STD.Mwskz;

    // =========================================================================
    // H3
    // =========================================================================
    @title: '전기 키'
    bschl_h3    : DE_STD.Bschl;
    @title: '총계정원장 계정'
    hkont_h3    : DE_STD.Hkont;
    @title: '특별 G/L 지시자'
    zumsk_h3    : DE.Zbzpw01zumsk;
    @title: '사업 영역'
    gsber_h3    : DE_STD.Gsber;
    @title: '코스트 센터'
    kostl_h3    : DE_STD.Kostl;
    @title: '손익 센터'
    prctr_h3    : DE_STD.Prctr;
    @title: '사업장'
    bupla_h3    : DE_STD.Bupla;
    @title: '부가가치세 코드'
    mwskz_h3    : DE_STD.Mwskz;

    // =========================================================================
    // etc
    // =========================================================================
    @title: '고객 번호'
    kunnr       : DE_STD.Kunnr;

    @title: '공급업체 계정번호'
    lifnr       : DE_STD.Lifnr;

}

@title : '펌뱅킹 setting [POSTING RULE]'
@odata.draft.enabled
entity ZBZPW01T0092 : managed {
    client      : DE_STD.AbapClnt;

    @title: '회사코드'
    key postgubn: DE.Zbzpw01postgubn;
    @title: '텍스트필드'
    text        : DE.Zbzpw01text;
}



@title : '집금 마스터'
@odata.draft.enabled
entity ZBZPW01T0093 : managed {
    client  : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '집금 단계'
    key zstep   : DE.Zbzpw01ecollstep;
    @title: '주거래 은행의 단축키'
    key hbkid1  : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid1  : DE_STD.Hktid;

    @title: '주거래 은행의 단축키'
    hbkid2      : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    hktid2      : DE_STD.Hktid;
    @title: '통화키'
    waers       : DE_STD.Waers;
    @title: '전표통화금액'
    tagrem      : DE.Zbzpw01wrbtr;
    //X=처리제외 , '' = 처리대상
    @title: '처리제외여부'
    x_hold      : DE_STD.AbapChar1;
    @title: '레코드 생성일'
    hddat       : DE_STD.Erdat;
    @title: '입력 시간'
    hdzet       : DE.Zbzpw01erzet;
    @title: '사용자 이름'
    hdusn       : DE_STD.Syuname;
}

@title : '집금 마스터'
@odata.draft.enabled
entity ZBZPW01T0094 : managed {
    client  : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '집금 단계'
    key zstep   : DE.Zbzpw01ecollstep;
    @title: '주거래 은행의 단축키'
    key hbkid1  : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    key hktid1  : DE_STD.Hktid;

    @title: '문자 필드'
    type        : DE_STD.AbapChar10;
    @title: '주거래 은행의 단축키'
    hbkid2      : DE_STD.Hbkid;
    @title: '계정 명세 ID'
    hktid2      : DE_STD.Hktid;
    @title: '통화 키'
    waers       : DE_STD.Waers;
    @title: '전표통화금액'
    tagrem      : DE.Zbzpw01wrbtr;
}

@title : '펌뱅킹 TCODE Log'
@odata.draft.enabled
entity ZBZPW01T0095 : managed {
    client  : DE_STD.AbapClnt;
    @title: '트랜잭션 코드'
    key tcode   : DE_STD.Tcode;
    @title: '호출프로그램'
    key cprog   : DE.Zbzpw01cprog;
    @title: '클라이언트'
    key slgmand : DE_STD.AbapClnt;
    @title: '통신 ID/번호'
    key sid     : DE.Zbzpw01sysid;
    @title: 'Host name for table TALTM'
    key host    : DE.Zbzpw01host;
    @title: '레코드 생성일'
    key erdat   : DE_STD.Erdat;
    @title: '입력 시간'
    key erzet   : DE.Zbzpw01erzet;
    @title: '사용자 이름'
    key erusn   : DE_STD.Syuname;
}

@title : '시재현황표 마스터'
@odata.draft.enabled
entity ZBZPW01T0096 : managed {
    client  : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '시재현황 구분1'
    key gubn1   : DE.Zbzpw01gubn1;
    @title: '시재현황 구분2'
    key gubn2   : DE.Zbzpw01gubn2;
    @title: '시재현황 구분3'
    key gubn3   : DE.Zbzpw01gubn3;
    @title: '시재현황 구분4'
    key gubn4   : DE.Zbzpw01gubn4;
    @title: '레코드 생성일'
    key erdat   : DE_STD.Erdat;
    @title: '입력시간'
    key erzet   : DE.Zbzpw01erzet;
    
    @title: 'SEQ'
    seq         : DE_STD.AbapNumc4;
    @title: '화면 출력 제외 여부'
    chk_del     : DE.Zbzpw01chkDel;
    @title: 'E:EXCEL , D:DELETE , UPDATE'
    type        : DE_STD.AbapChar1;
    @title: '최종 변경일'
    aedat       : DE_STD.Aedat;
    @title: '변경시간'
    aezeit      : DE.Zbzpw01aezeit;
    @title: '변경자'
    aeusn       : DE.Zbzpw01aeusn;
    @title: '사용자 이름'
    erusn       : DE_STD.Syuname;
}

@title : '시재현황표 마스터'
@odata.draft.enabled
entity ZBZPW01T0097 : managed {
    client  : DE_STD.AbapClnt;

    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '시재현황 구분1'
    key gubn1   : DE.Zbzpw01gubn1;
    @title: '시재현황 구분2'
    key gubn2   : DE.Zbzpw01gubn2;
    @title: '시재현황 구분3'
    key gubn3   : DE.Zbzpw01gubn3;
    @title: '시재현황 구분4'
    key gubn4   : DE.Zbzpw01gubn4;
    
    @title: 'SEQ'
    seq         : DE_STD.AbapNumc4;
    @title: '화면 출력 제외 여부'
    chk_del     : DE.Zbzpw01chkDel;
}

@title : '권한관리'
@odata.draft.enabled
entity ZBZPW01T0098 : managed {
    client  : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '사용자 이름'
    key uname   : DE_STD.Syuname;
    @title: '펌뱅킹 권한'
    key auth    : DE.Zbzpw01bankAuth;
    @title: '시작일'
    key sdate   : DE_STD.AbapDats;
    @title: '시작 시간'
    key stime   : DE_STD.AbapTims;
    
    @title: '종료일'
    edate       : DE_STD.AbapDats;
}

@title : '권한관리_위임'
@odata.draft.enabled
entity ZBZPW01T0099 : managed {
    client  : DE_STD.AbapClnt;
    
    @title: '회사코드'
    key bukrs   : DE_STD.Bukrs;
    @title: '사용자 이름'
    key uname   : DE_STD.Syuname;
    @title: '펌뱅킹 권한'
    key auth    : DE.Zbzpw01bankAuth;
    @title: '시작일'
    key sdate   : DE_STD.AbapDats;
    @title: '시작 시간'
    key stime   : DE_STD.AbapTims;
    @title: '사용자 이름'
    key recname : DE_STD.Syuname;

    @title: '종료일'
    edate       : DE_STD.AbapDats;
    @title: '텍스트 필드'
    memo        : DE_STD.AbapChar200;
    @title: '삭제 여부'
    del_ok      : DE_STD.AbapChar1;
}