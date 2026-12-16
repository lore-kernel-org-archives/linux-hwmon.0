Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408730;
	b=cmWi1Ucg1rq7xXp2GlIKqfv1pK9xrnIa0Pwqcr9ZMnpMSCwIv+kJEijKL0EH9oSUgC0x
	 NuyZia30TeCRTfEP+tJIZjoOGeGKd08rG6tlEOmycX+4XQKX/LX1nFDwrlNLTccUWYD+E
	 az/QP673pyVwyPOVNAT6x0kHEH6M2q54liV35+PvF+uVtNDs3W4FgFjyaDU4NXiZkkPDP
	 MdCBLFEv4jcRhJKwMtXWk5+2IeNVvcwBsBj5IellFXH/9TONkoHj2Ca27YLrX1gqamVvh
	 B5tqQo5a+BXILP9qjpJwaoA4BIZkOm4cBWZxWMuh0EboCo65fh3ulSUPMuAqwcV3S+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1nIjt+IHLccz6ldpxieubBvdrQUHCAEL3VxtaTgZFLQ=;
	b=yEIOTps1hhDwjKiuGFSrkaA+Q/BW+f4Cj1yPEUFbO8yH2pQtpq472oSO1WYpdElv1o6G
	 E8P/9uzPzbdz4fd2VZLIL3FFx7FYrB8fmvrpfNMu/x6feDR6J5EFrqVQobuMPZ83Te9Zj
	 5F2uBCvq+Sxm5wokJOeiV+Hv3OQCavfpvZE2TTErpY+5VkpFcHrFDH6uXGyxgoypziA18
	 BJ0hUQ2TOLNtOfY109tSGeeBWEhmmSsdrOz5FgwKdCdiIAgEygJpoz2ns0LkNScMrPJ5u
	 nU1S2xzSIZyBCmzdi6xRJ4Ky2urbCKSG0tsL3SZzcNw+AjMyakZuRE21JzlexrskL/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=eVmN6ze6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.104
Received: from mx0a-00823401.pphosted.com (mx0a-00823401.pphosted.com [148.163.148.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2655606A337
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2655606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=eVmN6ze6
Received: from pps.filterd (m0355085.ppops.net [127.0.0.1])
	by mx0a-00823401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AloV4148663;
	Wed, 16 Dec 2026 08:11:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM202306;
	 bh=1nIjt+IHLccz6ldpxieubBvdrQUHCAEL3VxtaTgZFLQ=; b=eVmN6ze6McZT
	CEU26cWv0Cm1Ltw8YU9cwR7yT5DvlwQMXH54ZIBIHGlMhaWHQsrrurSL+vUbcJT/
	zOh0ne1acebf/CFy9sa8rar0+jNZvxu38i5m5zXCE9W3xYuMF2LvWDP7SFsv9duK
	CPuyoEQgq+3nxtvA0+R+Jupf+mFwr1F+05Sx0am8xHw16Kmej8ecgKj2Ta0axWqy
	P8OxjCOZVJqUOJV/b50ewrkRnzttq/yFRldPwbVNFYiUSxv5g9cRU44Kgo+iLi8U
	MYGj5GI1a//P2w0jPhic5Yzxykgeht3vq7IuL0F83N0sz6nPSHlwItucM5nf6BqS
	fPMHQo0CcQ==
Received: from tydpr03cu002.outbound.protection.outlook.com (mail-japaneastazon11013017.outbound.protection.outlook.com [52.101.127.17])
	by mx0a-00823401.pphosted.com (PPS) with ESMTPS id 4jhmsddv8p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:11:51 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gqy1HAkKU4VynnDDLAKza/yh3qpU6eN736RFEN0etgDgOMcyOzK/wvFsolkRdXMl+tImu3Ep+pukhhO2UMF7auW7zgmzCi6JkA2+4cAZVlAyWZQcz+8C7g601zBy+/H4Qk5KWGaI+8acHN3faWC/MoCc80Me8OaR8rHeI6vMQ50i375GpxEldRU4YkUnfMpEhSO8AxOVhVHo3PSUVeSN35ZnqOJv5vsVBYYV7dtfrVui0C0BPT9XJ+qXLyTIWar4JDK072K8H3mQ1TBfp7vuKTe7xCJQn+RfUVogxj1uMNFExMcr7iKSsPXNlz5JyY38diR7MpM5ZVjN6imGg04AJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1nIjt+IHLccz6ldpxieubBvdrQUHCAEL3VxtaTgZFLQ=;
 b=NlvGssnL84ea5UWfU3T2BYqRI3oYWaPFP/XHSb9WLBuJqjmvtl/G5QRBrT6h92zu4LlIJ61+QjoMP4za2KpM/0r8EtJMQJgQodWWLFC0QF2cr502pZ3RQUdr/aVRv1nPmCykDtq0a2rwzcUnAMig6GrSU2RMicCNqy//0CXIfwkzIYZ7osnYDNX2VAz3zi+jw3hpMTI/zz3Y/DRdQDA6TV0D5tc9asGRudA/gS81Fr9S49Iet3DO4LpF/2gvbns7+PM0vGrXQixuwYm8tXPW0LWiDgpW1y7zIGJtkJKEacrfdSdvrqjmUylVohAdPCJKXo2YgkYGNRxfUE88tj59yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lenovo.com; dmarc=pass action=none header.from=lenovo.com;
 dkim=pass header.d=lenovo.com; arc=none
Received: from JH0PR03MB8637.apcprd03.prod.outlook.com (2603:1096:990:8f::13)
 by SI2PR03MB6439.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 08:11:48 +0000
Received: from JH0PR03MB8637.apcprd03.prod.outlook.com
 ([fe80::699f:723b:4200:763d]) by JH0PR03MB8637.apcprd03.prod.outlook.com
 ([fe80::699f:723b:4200:763d%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 08:11:48 +0000
From: Jiqi JQ9 Li <lijq9@lenovo.com>
To: Guenter Roeck <linux@roeck-us.net>,
        "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>,
        "linux-hwmon@vger.kernel.org"
	<linux-hwmon@vger.kernel.org>
Subject: Re: [External] Re: [PATCH v1 2/2] hwmon: (lenovo-shm-sensors)
 Document the NCT6692D
Thread-Topic: [External] Re: [PATCH v1 2/2] hwmon: (lenovo-shm-sensors)
 Document the NCT6692D
Thread-Index: AQHdjGH2oL5gTqm6AkmwCw2/bI+vKrddrM4AgAD4poCAAJ0bhw==
Date: Wed, 16 Dec 2026 08:11:48 +0000
Message-ID:
 <JH0PR03MB8637B773F071789EE3371B76835E2@JH0PR03MB8637.apcprd03.prod.outlook.com>
References: <20261215070019.32490-1-lijq9@lenovo.com>
 <20261215070019.32490-3-lijq9@lenovo.com> <sashiko-outbox-270101@kernel.org>
 <546732a5-13af-47a0-931d-a58b6885b898@roeck-us.net>
In-Reply-To: <546732a5-13af-47a0-931d-a58b6885b898@roeck-us.net>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: JH0PR03MB8637:EE_|SI2PR03MB6439:EE_
x-ms-publictraffictype: Email
client-request-id: 880db96c-ac3e-4c48-b1cf-b9ddc1c4ad14
request-id: 56e03995-e426-4539-6f25-08df5b4c3bb0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|56012099006|4143699003|11063799006|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 DN0PsuZ89HY4guqdjDWFlbccwwxUKO/sEPLZmmVdDnzR1jlqboUO3KJHAgRvShpPxqHuSbP+BPr+OqSd/1OfCj0dOqSjjI20WuDzm3/8xWqEi31IFyu3tSmVZ4/g92Agn/HPOGePfuGyHgjTraKcMQvBgIIkCHkGDqIacZDL2qiPgYWqsN1vLsJaOjJCk0+jsru2DPuTQLAW1E/JMkaKl34mnH7ud7NOt1dFqOzyNCrbjqsF9+i+1BjSA9rwOfwHGvzc4XMCcuban+GxMzoF6F2eAG+1XTWtTYvyxNjCeW9sr3owAq/5saEnuQwq45OA4ONGQRU1iCK5qtWk68SVayj8px43Omj8wZv7mctkqDpnX3g6LJrEzoRPb2CW/FfUwAbGA/yx85Q+OPXtIFroObz9FQLd6DlVjMV5eN2YsTGFC+opCOIsTwKTd+sGljGSYHJ3pSHv6yk9sqImgPe+4H8io2g3Liaxu9jdTzSbssaQv08f1REQZAoXjKOz+l6Y//ScRCCrhEfEoAkUozgN/+VaiViX2K32O1yXYE2qvUhDzvDmTXRKeuOdmEohz6bgmedxwWvFKmKcKyFGdzlApZsAAe6Aim/NwqX40EKfYRweSNB3E4viPRadjARXTWUx9hAWGPqdY5/H+VSuSajVkkZCHW5dcqxIsrhucup1Nfg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?ByhVh7hSbgJLG4Aw+HNzXJBuQ5pJHW3aeWcXD6ift8YN5SNXDgCpiu20?=
 =?Windows-1252?Q?k44dYIwVRXpWGkM0yZgFiVAk4UqXrtLeZ6ZI45ANhauIPeZ7+dbNFfja?=
 =?Windows-1252?Q?Wgaz0a9Urp1FkRuY+yvltCWiJ7ZOxb5wzTdfDJnuCCseEd5mpYXyKlc+?=
 =?Windows-1252?Q?gxF4xucpYH6n7nsuAqK+jB/GRiTWfoSNT04nC9sBg80KeOyePKgIpd5c?=
 =?Windows-1252?Q?RTK6RJOildsplBnxmsm6rkS3C4SBYcO1ESJOpycrq6GcBbNiIlQAhysq?=
 =?Windows-1252?Q?/gf7ycBBDXqIK+xIFrRpwQhlaYq7fVQMWyVqVwcxxBbameWn32QxQtr4?=
 =?Windows-1252?Q?LCawR6BDV/IFMq4PmwofM1c7JMllNoexhVUTelGA5XPtovTvi8kSSrom?=
 =?Windows-1252?Q?5ocqdZwY0bvVrYeUzE3nilNwzWe3zQYzI0O6uYI+iXx1BKhZI2cOqmuX?=
 =?Windows-1252?Q?9gBCnoO9HnXGLF86Y4JqnXS5eT4n1pnqoFqddEZTAhdgbbtV1Q83MUhM?=
 =?Windows-1252?Q?PcQ/ZjASz9W95grD5pIl50QzGyv0ktCh9CZrdOe1huuWURnnU1tHs6Ua?=
 =?Windows-1252?Q?Z74tbrqpaXtAPmlFTgosNhJcJGiltEKlZVNqtzydDel33EROwIq+958z?=
 =?Windows-1252?Q?VfLz6iUTue04oqJCNo/7JeKn3jSX/Rt2VhAkDbQQcLEtyS7zJ2AhTSjG?=
 =?Windows-1252?Q?yg/wjwU1p3OSovsOQneNRrQHLvVYI9ZQfTTQXAbFXzFIE5pHNa56/YEh?=
 =?Windows-1252?Q?c1TdZAHpHj/GdHFSGnV5NJH1GWOUxdhYMrnxaR+nM1oYWDEiN4crQ+F6?=
 =?Windows-1252?Q?5ovB3ih+7FWIjImkRaNrSXUrnbHykTgsRfcWnd5YVJVYNVFFT9aN9X0g?=
 =?Windows-1252?Q?5Z8DHrwUkU9sgP6K52iEv5+MuOdUsWEYRW8jfBhQJnjQeEc5GjLV4v+b?=
 =?Windows-1252?Q?A86VQ5YWe3/gw7wqbQn7SYtZN68rIGNIYQTDZFQ/W0m/lFjrIp6wbhLL?=
 =?Windows-1252?Q?0qHdpkoScpPZ93iU98jbXT3G44enXTeUr131laHLyEM9YW/LzTl6m9X2?=
 =?Windows-1252?Q?+a2aAh4uks6TTsjJHF98SunuiRltiPgTDLastL41EJg2lmFK5fpcWkkZ?=
 =?Windows-1252?Q?CAJbZqIyhswI4yGlElYv9okRmWVk4GQZr0y95ZdkRzkQMmueZHmXiZmz?=
 =?Windows-1252?Q?qt3bcJiVXTFB0JhXUHNHEItTCUarSazOOIKDJOwB79Srz6PeQs753+6p?=
 =?Windows-1252?Q?LY6+ij6oyG93+BApbK9ius6Hdzh6n02O3QdyUXsADK8tVAaNfexhGisn?=
 =?Windows-1252?Q?Kkke7HcPbrw3ElzVRbCnzRJ3/w+RWtRb0Q7GfWgFgt97rWA38ZaueiDE?=
 =?Windows-1252?Q?2cbwVXd3bDyigsUW8N6qS9MT5nr8QZwXo8mAfA65dU/eEAI8WN0YPz4t?=
 =?Windows-1252?Q?r0Ts5XbF0cbJGFgjfSWyeALIsP2fp3HMXCb9Z3EKFH4kg+yXPDETcYVN?=
 =?Windows-1252?Q?TcYUJnaP+rXjba/Fr5OQhDqDQHt55fZFSvgGk6hTgk4Hqe+LiPjaW55w?=
 =?Windows-1252?Q?CSPVJoejAZgPS/NgBNHcD8iB2Oy7LofRy6yBSZCCfKFD85Sv7M5gnqWE?=
 =?Windows-1252?Q?m6egAbWKZNxpgA/3V2f+tQHJY+xIBE9yx6r9yKejzDdstkrxz6JTBYKc?=
 =?Windows-1252?Q?iNeGzDuwRT3JLWqZmCbTknkwi2wQG5q95Mn+4r5s3r4NMTxjOCfVeZA8?=
 =?Windows-1252?Q?/BpboRwjZ1zMOU/GHstbqX0G4sBfKPGJw7rDJGYqW+q2UdtFCCkBvEIW?=
 =?Windows-1252?Q?rfgVtWt1IrYCIwNEJaMa0ZHEvCyYHO0IZQw5MUUyHFF43jiH?=
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Xbt3ajv/wCHYP3loCuo9/azcU5KYvEkmkMFb2rUMdKbhtDvUPryRB3SV7PsTVolaGjUr50TKv0vKOyHv7hIWIjX13dCImhG9t0e4Q8NtUNAknwO3aSSNVvztuuA2/zBPWK3CnFCmvvZnRg6LwB4QB39Kdr84ITN0LB+U+9QnckNTz1J+jmj8wVB6z7RRYmJxGvhwVZksHJWjv4eBcKDmD+do76iAisF+gUP49FCSH1W3sXIflKiOAZAznuItPUxmsN/f+WVy0hO4cIwgeEIbz/o8KB6dGJX2OhZSgJhr2Q7TucaTCygJmpv7ielv7+qlUVRN0A9o0GI4ti9DezJBPg==
X-OriginatorOrg: lenovo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0PR03MB8637.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56e03995-e426-4539-6f25-08df5b4c3bb0
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 08:11:48.6648
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5c7d0b28-bdf8-410c-aa93-4df372b16203
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3s1dwdR/Ri5XGoxnmVejmZfVLUcuDQRE7TfZVc/8rc4g06s5YWPVE6DvOaJIsbXF4ZcdzjyPTiS2N2sm39ll0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR03MB6439
X-Authority-Analysis: v=2.4 cv=UaPE26SN c=1 sm=1 tr=0 ts=6b2247c7 cx=c_pps
 a=j/YnF/EyPk0oJuoow9Q1ag==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=N659UExz7-8A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=ohM_6DErYqYCNn4jCPz8:22 a=8k6WQxmsAAAA:8 a=s3cGzHCzPq95kQP9JmEA:9
 a=pILNOxqGKmIA:10
X-Proofpoint-GUID: KTn9EcOosHYU8pLqVwswMYzM68WkEgxK
X-Proofpoint-ORIG-GUID: KTn9EcOosHYU8pLqVwswMYzM68WkEgxK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMiBTYWx0ZWRfX2o0wmt5Tvim7
 z3QkEDLe1T86qUzYl8Ro5udVJIsUitEBh/WcApqdvTGch4LytpcCm3QzbMwX3E774WzyKaIaQL4
 Rl2gjYihJk1YwN0VT3Cbu+UHZ4R6Kas=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMiBTYWx0ZWRfX05NXCftKP3LY
 lnAHgmAHuHliCQnm4uyIGveDdWk5dwhxXh3Dlh6/wX6SrUejBhX63+SkwwPobsv7f5KtNtqUrlL
 ub3Xblls4zsTPU4FufzPRNROVgeUMRO8V53dWcFxx1cxAkBfF9/kmzbP+r6Eb9uYS3xsG8b2luj
 sf52kyopXwsNCfON69lIxc++5TI5dtUzTGgMrMvRs7jYGughUhRm06mKDE4lYZuMzi80t/l8nUR
 MRPHZLa9SXCk1xaDWLy1szF8+ln6iyfPrO8kB5dVgnNruKbqN4vYOo/PZj8T3vR0qkOkG6HmtEd
 OMPoUQmi9YcShTPwRqwrqevEaEck2xcMg1E6+xeR0w/+luoxAZ1doY31VlxP1oJYZ2QSBGMjmJP
 QpjFLIFWIdq/bTCziuCgfvTIzQ2QWoX8SkloSSKeOpxN9H24jtPTeNPDhzWpv6/nKogx19eMuaQ
 1foJUFTVfJUcYDYASTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 adultscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 priorityscore=1501 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=-20
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160032

>> Thank you for your contribution! Sashiko AI review found 2 potential=0A=
>> issues to consider:=0A=
>> - [Low] hwmon: lenovo-shm-sensors doc omits NCT6692D despite commit=0A=
>>    subject=0A=
>> - [Low] hwmon: lenovo-shm-sensors sysfs table lists temp[1-5]_label=0A=
>>    unconditionally=0A=
>> --=0A=
>>=0A=
>> commit 724ce4c52b0660d1f24b32b1d0d39ec9d3139d73=0A=
>> Author: Jiqi Li <lijq9@lenovo.com>=0A=
>>=0A=
>> hwmon: (lenovo-shm-sensors) Document the NCT6692D=0A=
>>=0A=
>> This commit adds the Lenovo ThinkStation P3 Tower (board 1064) to the=0A=
>> supported systems list in lenovo-shm-sensors.rst and notes which=0A=
>> temperature channels carry labels on that board.=0A=
>>=0A=
>>> hwmon: (lenovo-shm-sensors) Document the NCT6692D=0A=
>>=0A=
>> [Severity: Low]=0A=
>> Should Documentation/hwmon/lenovo-shm-sensors.rst mention the NCT6692D?=
=0A=
>>=0A=
>> The subject says to document the NCT6692D, which commit "hwmon:=0A=
>> (lenovo-shm-sensors) Add support for the NCT6692D" added to=0A=
>> lenovo_shm_chips[], but NCT6692D does not appear anywhere in the file.=
=0A=
>> The Description section still names only the Nuvoton NCT6801D, which=0A=
>> implies board 1064 uses an NCT6801D and means searches for NCT6692D in=
=0A=
>> Documentation/ will miss this driver.=0A=
>>=0A=
>>> diff --git a/Documentation/hwmon/lenovo-shm-sensors.rst b/Documentation=
/hwmon/lenovo-shm-sensors.rst=0A=
>>> index d4534398ddaaf..917d30a6e027d 100644=0A=
>>> --- a/Documentation/hwmon/lenovo-shm-sensors.rst=0A=
>>> +++ b/Documentation/hwmon/lenovo-shm-sensors.rst=0A=
>>=0A=
>> [ ... ]=0A=
>>=0A=
>>> @@ -27,7 +28,9 @@ than by the controller, and therefore differs between=
 machines. The=0A=
>>>   driver selects a layout by DMI and then checks that the candidate win=
dow=0A=
>>>   holds plausible sensor data before exposing it, so a machine whose=0A=
>>>   firmware lays the window out differently reports no sensors rather th=
an=0A=
>>> -incorrect ones.=0A=
>>> +incorrect ones. On the 1064 board the offsets are the same; its firmwa=
re=0A=
>>> +describes the CPU, PCH and system temperatures, so those channels carr=
y=0A=
>> +labels there, while the remaining ones and the fan headers do not.=0A=
>>>=0A=
>>>   Sysfs interface=0A=
>>>   ---------------=0A=
>>=0A=
>> [Severity: Low]=0A=
>> Should temp[1-5]_label in the Sysfs interface table below also be=0A=
>> qualified as conditional on the layout?=0A=
>>=0A=
>> On board 1064, lenovo_shm_temps_p3twr_g1[] leaves two temperature=0A=
>> channels with NULL labels and lenovo_shm_is_visible() omits the=0A=
>> corresponding sysfs attributes.  The table currently qualifies=0A=
>> fan[1-10]_label as "Fan label, when the layout names it." while still=0A=
>> listing temp[1-5]_label unconditionally as "Temperature label.".=0A=
>>=0A=
>Please make the changes suggested by Sashiko (in both patches).=0A=
>=0A=
>Thanks,=0A=
>Guenter=0A=
=0A=
Hi Guenter,=0A=
=0A=
Will do =97 v2 applies both Sashiko items (naming the NCT6692D in the=0A=
description and qualifying temp[1-5]_label) plus the two stale comments=0A=
in patch 1; the per-patch changelogs list them. I'll send it out a bit=0A=
later.=0A=
=0A=
Thanks,=0A=
Jiqi=
