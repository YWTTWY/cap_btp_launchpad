namespace structures;
using { dataElements.std as DE_STD } from './dataElements_std';
using { dataElements as DE } from './dataElements_w';


aspect Zbzpw01s0020 {
  created_by            : DE_STD.AbpCreationUser;             // ABAP Type: abp_creation_user
  created_at            : DE_STD.AbpCreationTstmpl;           // ABAP Type: abp_creation_tstmpl
  local_last_changed_by : DE_STD.AbpLocinstLastChangeUser;    // ABAP Type: abp_locinst_lastchange_user
  local_last_changed_at : DE_STD.AbpLocinstLastChangeTstmpl;  // ABAP Type: abp_locinst_lastchange_tstmpl
  last_changed_by       : DE_STD.AbpLastChangeUser;           // ABAP Type: abp_lastchange_user
  last_changed_at       : DE_STD.AbpLastChangeTstmpl;         // ABAP Type: abp_lastchange_tstmpl
}

@title: '결재'
aspect Zbzpw01s0030 {

    
    @title: '1차 승인 여부'
    conf1       : DE.Zbzpw01confst;
    @title: '1차 승인자'
    cuname1     : DE.Zbzpw01confuname;
    @title: '' // !@#$
    conf1_at    : DE_STD.AbpLastChangeTstmpl;
    @title: '1차 승인 일자'
    confdt1     : DE.Zbzpw01confdt;
    @title: '1차 승인 시간'
    conftm1     : DE.Zbzpw01conftm;
    @title: '사번' // !@#$
    sabun1      : DE_STD.AbapChar10;

    @title: '2차 승인 여부'
    conf2       : DE.Zbzpw01confst;
    @title: '2차 승인자'
    cuname2     : DE.Zbzpw01confuname;
    @title: '' //!@#$
    conf2_at    : DE_STD.AbpLastChangeTstmpl;
    @title: '2차 승인 일자'
    confdt2     : DE.Zbzpw01confdt;
    @title: '2차 승인 시간'
    conftm2     : DE.Zbzpw01conftm;
    @title: '사번' // !@#$
    sabun2      : DE_STD.AbapChar10;

    //최종 승인?
    @title: '승인 여부'
    conf        : DE.Zbzpw01confst;
    @title: '승인자'
    cuname      : DE.Zbzpw01confuname;
    @title: ''
    conf_at     : DE_STD.AbpLastChangeTstmpl;
    @title: '승인 일자'
    confdt      : DE.Zbzpw01confdt;
    @title: '승인자'
    conftm      : DE.Zbzpw01conftm;
    @title: '사번' // !@#$
    sabun       : DE_STD.AbapChar10;

    @title: '반려 여부'
    rejectst    : DE.Zbzpw01rejectst;
    @title: '반려자'
    rejectuname : DE.Zbzpw01rejectuname;
    @title: '반려 일자'
    rejectdt    : DE.Zbzpw01rejectdt;
    @title: '반려 시간'
    rejecttm    : DE.Zbzpw01rejecttm;
    @title: '사번'
    rejectsabun : DE_STD.AbapChar10;

    @title: '삭제 여부' // 삭제 여부?
    del_ok      : DE.Zbzpw01delok;
    @title: '취소 여부'
    cancel      : DE.Zbzpw01cancel;
    @title: '전송 구분'
    sendst_c    : DE.Zbzpw01sendst;
    @title: '이체 결과'
    restst_c    : DE.Zbzpw01restst;
    @title: '반려 내용'
    reject_memo : DE.Zbzpw01rejectmemo;

}

@title : '전송상태'
aspect Zbzpw01s0040 {

  @title: '전송구분' //!@#$ Gui에선 sendst_c과 같은 Zbzpw01sendst 타입의 사용 
  sendst    : DE_STD.AbapChar1;
  @title: '이체 결과' //!@#$ Gui에선 sendst_c과 같은 Zbzpw01sendst 타입의 사용 
  restst  : DE_STD.AbapChar1;
  @title: '전문송신일자'
  sdprdt     : DE_STD.AbapDats;
  @title: '전문송신시간'
  sdprtm     : DE_STD.AbapTims;
  @title: '전문수신일자'
  retdt     : DE_STD.AbapDats;
  @title: '전문수신시간'
  rettm     : DE_STD.AbapTims;

}

@title : '요청자' // 현재는 사용 X
aspect Zbzpw01s0080 {

  @title: '요청상태'
  reqst     : DE_STD.AbapChar1; 
  @title: '요청자'
  requname  : DE_STD.Syuname;
  @title: '요청일'
  reqdt     : DE_STD.AbapDats;
  @title: '요청시간'
  reqtm     : DE_STD.AbapTims;

}


@title : '공통부'
aspect Zbzpw01sfbtcomm {
  @title : '전문구분코드'
  doccod  : DE.Zbzpw01doccod;
  @title : '업무구분코드'
  jobcod  : DE.Zbzpw01jobcod;
  @title : '전문송신회수'
  sendct  : DE.Zbzpw01sendct;
  @title : '전송시간'
  sendtm  : DE.Zbzpw01sendtm;
  @title : '응답코드'
  rplycd  : DE.Zbzpw01rplycd;
  @title : '은행 응답코드'
  brplycd : DE.Zbzpw01brplycd;
  @title : '조회일자'
  seardt  : DE.Zbzpw01seardt;
  @title : '조회번호'
  searno  : DE.Zbzpw01searno;
  @title : '은행전문번호'
  bdocuno : DE.Zbzpw01bdocuno;
  @title : '은행코드 3자리'
  bankcd3 : DE.Zbzpw01bankcd3;
}