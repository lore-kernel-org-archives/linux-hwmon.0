Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936814;
	b=KWCPLVtXF9UHGnps2mrF7/wJjqJq48iXtPBeg/8yFzxPzup6+WGDKrhjz3LyuNwwebLD
	 DEDy8PHW0wjJFg6JpCMSZj/I/z0djmYP5Z0vXaZnrTi3XfHtGGgqwkNNdCqhIZ2JrJTZt
	 aixekRUvoTyuAPaGjqS6ZYzBrY8BMhDBNgixVV9ou4Gtcy2ZJKnadVWFdEZwtwyxhY2cA
	 bex7vvHJsQdncrHHgaL7z3A2gSrMWfwNIhoQr4KIEBjkqZi3gQgPvMMGLXJ1/G0VedRUT
	 YeNahYaSG2kJm+XFFx/yMAJwbmzgWAdwcqyUuXhUY2bZ9YKQGbsfNcZzgx+TZa20xKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=cr3nyxCyP6f1J1HFHlMmTnGcV2fSQrRiadtPJZL7VHQ=;
	b=q3s3qTQZ0vDSkRmSeYRldlc9jleuSVPO9XVZjoy49A7dpb+5AsIimHttBkzpByrQRXQY
	 kawp4Th8t5Gpphs+fdOri82nf90q0Wlei8mjK2ntMlN6pq69pqSfW9uMTW1HT03wgjmZL
	 3i8wyyeZXoEYJuIAOqwChQQD6k7yr4cOonKSfFNiWLR+jO4kWR7dlUwfGGVrLQWsBjAch
	 JuCsGDt7xlXKHbqIw+fOXH/TA1YVqds4r6aheifYgkCbPxMzTOf4s314o34+4zVB9vIM0
	 sf12lzLU5sSrnVbdwU/Ak9Ee+2o+md0tuXkIpWvbNEWDu9K1ig8hY8aMVt9xIOmZdCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=sQrT9xWx;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=jynLEcDr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9B0606A685;
	Thu, 10 Dec 2026 21:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9B0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=sQrT9xWx;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=jynLEcDr
Received: from pps.filterd (m0134424.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGBacS3951538;
	Thu, 10 Dec 2026 21:05:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	jnprhpepp0429; bh=cr3nyxCyP6f1J1HFHlMmTnGcV2fSQrRiadtPJZL7VHQ=; b=
	sQrT9xWxi0ZdEkhGCtn/Bpg78c7IYkUK7klFBB3f/lIjJ6Xg8QPBHX8tNDYAjWlD
	GcFsGydRUsSTnf4iJPxdkT0URrUbdJ2jvp2ShFqHWCDQ8mf+/gbyRmyVmmkvvJCO
	sC/9o6KCD+XhmGtL/98jgRjTlYSC24ZRKrywJmC7dUVEW891swGTazcS040UvcrF
	fhPKxDz5s2E38INaT/CgaVUWBexyJv16kXRIQ+MMb/Ie9p6Is2L8TGGgypwUc6M/
	0c2ilFLxNe/sWS4Vq3ABcWk0mMVmgcrYv/aFaLNJVP7D0ZSoNwsT7KtrLqVw05EG
	MgslVA1pRlTEg9IfXyJjvA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013023.outbound.protection.outlook.com [40.93.201.23])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jfycwkv0a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 21:05:55 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hb9GlHZ/PZyKKPvMdch8oEpWIIA8AISo26wibjhcNC6AVMNzpqWG24g6Zz1KFbTHqEE3bzZu3+qD3R4OmsVY/IGsFH2E2csRwge86bUhUTcNUK1BlrNmbsbBJszVUou3Ga3DyRFfIXtboR9OLk4YcIbuu9ZLLMdE2oY3uO18uhmrLNByq6tjXm34IyEOHvPGY11c46lXHtEvl8Bnp7NU2XfVXLKpdQVRpRFZcAzkMyqeJlxK7FRSVBR+tujSxymU9tOqfVrCMxm/teOb84AkJZE7wrVOiAlLptregm6PA80rguXxHbho7Fa2gx6jJF7GF0K3yqDyLJMeNSnYAZdSHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=cr3nyxCyP6f1J1HFHlMmTnGcV2fSQrRiadtPJZL7VHQ=;
 b=b0A5UtACCTy/jtSJXPDhUPir/tz1jcn1mDdGTtOGRiV2N7phMqAKT2L5k6kho4qyTM1wYaEzhXxhEasEMAGrz/y7tSqGoIYDaXycFz/nqCf7OMVf2vpFfXYTFw+acHUWWDgkDIsKFyGXx+ho2LY7hbL9USACLCc3Y7z6WuqPyPYGFXMvEhCFZtXWvxx7JlHfo+W3KgKX8Jl5AK9tt3nXSi76Un5XBc+5AQYlrnOB7h+3GiGNxG7wrwH+7NIwgqUe+h54dyNbiTtTr/65c4q/zNKc9G8Ru6kppiN1o3SO1T9zLMMJ3bQtZfddIaZgxLJBirwgr4QtzsYBqN5JA/10Qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=juniper.net; dmarc=pass action=none header.from=juniper.net;
 dkim=pass header.d=juniper.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cr3nyxCyP6f1J1HFHlMmTnGcV2fSQrRiadtPJZL7VHQ=;
 b=jynLEcDrCZWrKLYlDx9ZntBwk+e8NC8IFU5tqrL0ereqqyEBNdRuClnM8ffMrG9a5cWHKfqHT3x5x7H26r4LvKAQRaKkUm5NEUTLR8fIj8u3OaVEl9C4848KwHE/g9HPehsIkQXL1EkL8zBoFiRr+cNCddrii+nf8Y3aRlfu+eSwYQS5SiCS6RY8BHR3lrYyqt3g2N+lR4T3h7DAT9p/myAfk0MY3+4a5D8tzXjctAKjaHiYkdwoghicyZMuLH3K23Z4bE7pLejLYx3g36Ldt6vBWPGuda/nuOmrd1/HdhVcF/lamMHhz5U1bG+rxrfNnZOHEISobYIA0VVTNSBCVg==
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 (2603:10b6:170:205::7) by DS4PR05MB998627.namprd05.prod.outlook.com
 (2603:10b6:8:350::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 21:05:52 +0000
Received: from CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78]) by CC6PR05MB334553.namprd05.prod.outlook.com
 ([fe80::c8a6:3754:bd16:5d78%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 21:05:51 +0000
From: Debjit Ghosh <dghosh@juniper.net>
To: Guenter Roeck <linux@roeck-us.net>
CC: Rob Herring <robh@kernel.org>, Charles Hsu <ythsu0511@gmail.com>,
        "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
	<rdunlap@infradead.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor
 Dooley <conor+dt@kernel.org>,
        "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
Thread-Topic: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
Thread-Index: AQHdiEQIR0HNqVjS3kC9DGJroVAUk7dWhWUAgAAfAQCAAB99AA==
Date: Thu, 10 Dec 2026 21:05:51 +0000
Message-ID: <18EDDB23-40A0-42FB-923C-04369AC9685B@juniper.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-3-dghosh@juniper.net>
 <bdf866d3-8922-43ee-9418-b4965c7ccaec@roeck-us.net>
 <FDB3E422-F9BD-410B-9594-1E8307B3A94B@juniper.net>
 <ab4ad7d2-edba-4309-866f-ac7030749e05@roeck-us.net>
In-Reply-To: <ab4ad7d2-edba-4309-866f-ac7030749e05@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=juniper.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CC6PR05MB334553:EE_|DS4PR05MB998627:EE_
x-ms-office365-filtering-correlation-id: c7a8f198-246c-4c7e-a5f0-08df57015f77
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|4143699003|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 IK9f0H7q0uk0v1rW8C9n70orLSA7oS6iBUDD8jMQAieM4WUXX4echVMk+TyQrnd/KbghIBBqU6BuDfrkvDO6QTqzH7kHVFElpA2+bQEloXrxz+SeSUYR4g8BFE+N6ckRPCL4RmgR941+DC8w+Q4uFjqMm5gytvLDL8xNtXqtHve0Ryd/ZFWAF+4NqAMNwOTfu0OQjo0JYfrxMs8hIOrqo6Q/RzQg0MuRDveEB3Y9wPJEPSWArhfDPnzwniN8NU+YkLCtsU1DBt5KqAfFZaxmaVjIQfrbbhdsGLLxqAualFlKrx4AG55K10+w5e2/WbBGLIU+4ei0h6QsTnqWzqvEhJhZOvkmmkCnTJldS2fLd08F8l9yU6wU29ByJLQSpXUbWO7yEIHe3KANmLPl8sG80/LW1xVu9vQHS3MtHxVmQ9axu/7dmkQNUVmKTpg9X8FhFL3fhvquWflFbBhopKO5CShgwGAbfA1dd3RQTWQs14tt/aD/Q3D088p1mtRKff6cIzWGDavuhUsVir+bDMezPxJbG/GW5lV3J0Y2uukenjlnJD/CIitNfw3VYU9sFYOxtkW5ii48B2wrs5WyGMHcbq4/uiLaKtx0Qzz+MoxwWtZ466guAKOdzzfXfjwCqQ1IaiYEidfkk1Lp/ZB4EG9uVYsIEogszkeLCZz8V6nGuYQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CC6PR05MB334553.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?N1VxWmE3MjF6MS84K1ZSM3lSTTYrMUVRNnNDMlRpZzhQYW1FRXVUWkxLRkUw?=
 =?utf-8?B?RXczREZCYzJFL1hOQnYwYVk0WmJDK2hRbzBDYjhuOHlhczI2REFzeUlBYlQ5?=
 =?utf-8?B?dlhpRjU1QVpKdnVFK05JLzJ4VmdYbXpWZ04vVW1Rc0tvZzI2bEJ6a0hOK0xO?=
 =?utf-8?B?U0xXQ1dtREcyQWRia2JkekZRa2FnbDhxNW8wdkx3cStaV3Via2NibzFJZ1k5?=
 =?utf-8?B?RndxVTBjM21nN1Yvb2NSR2V3RGdKZmxqUVdKWjhoZDlmSnFRZFk1SUlpU2pX?=
 =?utf-8?B?MGN5R0JzNkhEMkVRMllwR0NIcEVQZUdRUDh0WDhvdDM3WDBrMS93ZjlFTWpl?=
 =?utf-8?B?bURVck1JV1N6Q1ZseU55QzcybHNpZ2M4bEgyM1l3VHRGVkQzQTdVTlBGS0h2?=
 =?utf-8?B?a3VJQU1qUHpFYXhPV0Q1eGtlR1RuQ2hVa0ZoRTUyUytQWFh4cTg4SldxWlRW?=
 =?utf-8?B?a3gyWVhLcWdmbTE5aWVVUEx6dU9SeVNxeWptWURGT3BuUUQrMDJ1SGFOM2VE?=
 =?utf-8?B?VUs3RjlQRmpScFYwSEtROEJwVUVaZXEzV1RuSEZveWFLWXNOc25reEtHYkpR?=
 =?utf-8?B?QzdHcnFNaFNiVzZzVjhDa3BuSkdCY2x1cGh2UWpqS0JGcC9XdUpHRFF6cHlD?=
 =?utf-8?B?MXk4NWFhazIzSEFnWCtiTno5VWxrYmExK3AweHgzSjBzOGtKUTkxQkk2V3Zr?=
 =?utf-8?B?YlZaVHVjNWJvZUpnc0FOTXdmeVQ5U3hDajl4VjY4RlhqT3ovSGJTY3p5Um5s?=
 =?utf-8?B?RTRZc3Q5QlEwVGJFTWtYbmQ1TDhEVE9yaUkyS0J0S1hpWWVHa3RNWVVjQ2pF?=
 =?utf-8?B?cWV3T0srL1lXdzhYM0F5VHdIT1NLWU9mdFdxNFZDa3hvZGtEKzlhc2swWHNl?=
 =?utf-8?B?R2lLL3M2L2loS3pVRUNObXhSVVRvdGVjTUI2Wld3bEsrd2hpaHVBUmRqZWxo?=
 =?utf-8?B?MjAyNFpOWkl2Y0dUbWpJdVUyZnNSSE96b0t4c3oySThleUVZYXlYMEp1WXlT?=
 =?utf-8?B?dCtkVk1URERBQ0JUd2FiQjZTZ0tJMDRGWTRYa0VTRjd2c29EeUNkbWZhWWt3?=
 =?utf-8?B?a1lvVncvYUtUdThiVnB1MmpzSmpWMUZIVmwxY0ZyS3lKUllUZW1BK2ZiNU1k?=
 =?utf-8?B?WG9iVFpWV3YwQ253TEJ0MkRqNUpyZFBwSkNPWUQzZUZXN25PMHlydEJvMjdi?=
 =?utf-8?B?T0Z6Uy81YWtpTXdXdFh1bnEySDY1dnJuZ1pVQWsvc3BOMVFYZzlTdHZuMGlk?=
 =?utf-8?B?K0MxS2h2MU91TnJjYmxncmtLQlhkRGl1RFJ6clM0THU4THpYQWZtQzRPWUR2?=
 =?utf-8?B?d2RDQUhsRE5yTUoyTHFEWkJodDJyKy9CUjJ0NklTTDU2TzZVK3JlckdpNU41?=
 =?utf-8?B?aWYxRllUV1JRcVN3cUhNU2VkUFNvNnFEckRxY3VnRWsrYU9sOXpDU1RzMWRQ?=
 =?utf-8?B?VUo3dS82ajlBckkzM2MvbldtTEdqTFk2dUI1akFHYnFQY0NXM2ZQakswdytC?=
 =?utf-8?B?ODRqcUpxdUFGUUFuQWFIYmpBMUFSSDlxMkZPVlF5Vldwb0NtYTcwTjdiblJR?=
 =?utf-8?B?b1ZzZ25iSmJTcEJpTWpXbk1PaEhtNTVPN1k4ZnIvWjBBWlhxN3hhVWR0R1Fm?=
 =?utf-8?B?a21id3QzekZjdWoySVhSNHJLL0x0TVd3QUUzNmdXdG1sREQ0MTk1dVR4N2Fv?=
 =?utf-8?B?M1RENkQrQnh1RlZBWkFiT2dWRytQaXNpL2hqaDZkblBZM1V3UnlCUTQzT0N1?=
 =?utf-8?B?NW9qQ1V1NkM1eGpzOVRyTXFSM2ZLL3dFYTBBT0F3UVBYYUVBYzNiRTM3VC9N?=
 =?utf-8?B?c1JxS251NTdJc1I4dk81Y1hBTFFCWlV6ZEJRNnJqY0NjZ21YYjBCSWlScXpW?=
 =?utf-8?B?L1JQQzNFL1habndraEVEbncvNTVDQjJiT1I3bG5lVkhBOFhtaFVVUjZyVEl5?=
 =?utf-8?B?dE1iS0xkNnFPcjViVUZ2aWVQdkFjY2ppYy93MVhQRHhDOTBuem9xQ25ZVmpp?=
 =?utf-8?B?TkFPMERCVUtvVUJWR2R5eW5sTnRuKzhMd3JIcXV5Q2hlQ01uZ2c1S1JZcWJT?=
 =?utf-8?B?cGowd0RvWVBUbFJ6aDJUZCtkbDF1cWgvQ0FMZm1XNUw5S2tEVkQxb2FCVmFp?=
 =?utf-8?B?V21MTTlBNDJqMUFGalIzTHJGdjRHRnRJWk9lOFBnWjJhUm5LZU1HanllRnAy?=
 =?utf-8?B?Ni85bms2TUpXOFhPMjhuNXNyUm9qYmRGQ2VIVmVSakJpMFhLQk9DSUtRd3hx?=
 =?utf-8?B?czcyYUR2VnhhR1pma3NwMGEzb1pHZmdsMG9Vb2tlYlJqVzBGeis2bHN0QUtJ?=
 =?utf-8?B?TkVuYVp6a1lIYjJsb1JWZFVLU2FRZldwMmU0ZEo4cXRhUGlXZzJXdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <443C56D2C06F994399D98215EDC9CA14@namprd05.prod.outlook.com>
Content-Transfer-Encoding: base64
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
	Z0uh/EBJIu8MZX5XiyLMKLWFLcnYJeMGz3L9ODr0ZP7Wlc745z8xnpBiIB34j5XRgAbBg38D1GsH0mVFbCF39lwzXlz1rinOsXUsGAHK2Blo6Rv1kcZ8iMqtWd3UaIoVUunfwkkM9AAL5TslnyFP8N8q/A5MiA8MNVNk8II+4Gz4/F3CY/Q/UoWVSPZtzziQLf67dV/rnmZDA02JiKLAs2CdUMLVRCj2vmR5ZUEeck7zEqLLp0kIWv1oYi6D3cFQ8+roXbP2wOedvTkbMujZ9BqOj4EXkWWvHXCWEQLJSdERe73Rv3fdsKcfcWGV1NWLGximATBalgxZ7Mj7THZICg==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CC6PR05MB334553.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7a8f198-246c-4c7e-a5f0-08df57015f77
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 21:05:51.7821
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cc1tbF+fj7TpwaIVrhTSGI+CKcxG58n2YyezgWEeSkaM/KSbJbNuK5lXH9jEbM4YjHkuAYndMbs8ZpX7YFvs9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR05MB998627
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NCBTYWx0ZWRfX1X3UOXhDmNfR
 tUG08GBVCwrQ2ctcB9eyLVNpkOGw4boGOIuvp1aThB/3JjSbHY9fzwevuPfIViYnlEpNlLZejbx
 UqCOF57y+2KFQV/+VJpcmvpzpaBx6d4=
X-Proofpoint-GUID: IdMgITFBilvMdmsz276oSP7IoYKCN6lk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NCBTYWx0ZWRfX0Fb33LvIcnvW
 i9lAYEgvjLOTNuKz360McOzymtHfaOJkTeistINpvQX2wj2HHrQR0H50rjYLU3uJBPXt3jyVJyv
 zW3dIz+OldRR5VNoUfa9vlYre4q70r8olG7x8Je7ciBcB0haJ8m6s5x2k2rY7Bmqf6VxuIofzvJ
 rifddx/HzEA2DbQ/fYvvjqcaTP79I8ktoKy+cVnFOI1p1y+ruVahUkF/F07Gg7AxLpaDu18NPLM
 1tIRbODgTWYLMDYtn6QvdZ6RyifLSDQI9mxJuoTOe/0/AB87hEHS8UOP/TVej3k/dc3ahcsTXLV
 xbFWcShigwmaTguB+x2O1609LdP5Ku82nEZSpAuZS20zORHi7KnopJBt0jdVPnbKQ82mlZSUH/o
 NszGZAZQAGIHkByPhM5ql6OStOJA3L/aLabl7ZlOwZoEyk3/OXVc13htPX42cFz3PijWsHnZUrk
 dFvYeU3FoDCD7wi30Sw==
X-Proofpoint-ORIG-GUID: IdMgITFBilvMdmsz276oSP7IoYKCN6lk
X-Authority-Analysis: v=2.4 cv=e6+T2qp/ c=1 sm=1 tr=0 ts=6b1b1433 cx=c_pps
 a=lrInUZDIVE0OTqvzw4499w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=gQcMVamqm3wCPoSYhaRC:22 a=3haJ9R1Aw3gUfsUHDaCR:22 a=VwQbUJbxAAAA:8
 a=KtC3Zy30AAAA:8 a=_jlGtV7tAAAA:8 a=MvuuwTCpAAAA:8 a=T0Q6_ckAR8IK9BmBz24A:9
 a=QEXdDO2ut3YA:10 a=ZiCp3jveahJobFVY1DVN:22 a=nlm17XC03S6CtCLSeiRr:22
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100084

SGkgR3VlbnRlcg0KDQo+IE9uIERlYyAxMCwgMjAyNiwgYXQgMTE6MTLigK9BTSwgR3VlbnRlciBS
b2VjayA8bGludXhAcm9lY2stdXMubmV0PiB3cm90ZToNCj4gDQo+IFtFeHRlcm5hbCBFbWFpbC4g
QmUgY2F1dGlvdXMgb2YgY29udGVudF0NCj4gDQo+IA0KPiBPbiBUaHUsIERlYyAxMCwgMjAyNiBh
dCAwNToyMjoxMVBNICswMDAwLCBEZWJqaXQgR2hvc2ggd3JvdGU6DQo+PiBIaSBHdWVudGVyLA0K
Pj4gDQo+PiANCj4+PiBPbiBEZWMgOSwgMjAyNiwgYXQgNToxNeKAr1BNLCBHdWVudGVyIFJvZWNr
IDxsaW51eEByb2Vjay11cy5uZXQ+IHdyb3RlOg0KPj4+IA0KPj4+IEhpIERlYmppdCwNCj4+PiAN
Cj4+PiBPbiAxMi85LzI2IDE2OjQxLCBEZWJqaXQgR2hvc2ggd3JvdGU6DQo+Pj4+IEZyb206IERl
YmppdCBHaG9zaCA8ZGViaml0Lmdob3NoQGhwZS5jb20+DQo+Pj4+IE1QUyBNUFE4NjQ1IGlzIGEg
ZnVsbHkgaW50ZWdyYXRlZCwgaGlnaC1mcmVxdWVuY3ksIHN5bmNocm9ub3VzIGJ1Y2sNCj4+Pj4g
Y29udmVydGVyIGFuZCBvZmZlcnMgYSB2ZXJ5IGNvbXBhY3Qgc29sdXRpb24gdGhhdCBhY2hpZXZl
cyB1cCB0byAzMEEgb2YNCj4+Pj4gb3V0cHV0IGN1cnJlbnQgcGVyIHBoYXNlLiBUaGUgJ1AnIHZh
cmlhbnQgaXMgUE1CdXMgKDEuMykgY29tcGxhaW50Lg0KPj4+PiBTaWduZWQtb2ZmLWJ5OiBEZWJq
aXQgR2hvc2ggPGRlYmppdC5naG9zaEBocGUuY29tPg0KPj4+IA0KPj4+IEkgaGF2ZSBhbm90aGVy
IHBhdGNoIHBlbmRpbmcgZm9yIHRoZSBzYW1lIGRyaXZlciwgYWRkaW5nIHN1cHBvcnQgZm9yIE1Q
UTg3NDYuDQo+Pj4gSXQgZXNzZW50aWFsbHkgY2xhaW1zIChvciBhdCBsZWFzdCBzdWdnZXN0cykg
dGhhdCBzY2FsaW5nIG9mIHZhcmlvdXMgbGltaXQNCj4+PiBhdHRyaWJ1dGVzIGZvciBtcHE4Nzg1
IGlzIHdyb25nLg0KPj4+IA0KPj4+IGh0dHBzOi8vcGF0Y2h3b3JrLmtlcm5lbC5vcmcvcHJvamVj
dC9saW51eC1od21vbi9wYXRjaC8yMDI2MTIwOTAzMzYzNi4xNDgxNjU4LTItd2Vuc3dhbmdAeWVh
aC5uZXQvDQo+Pj4gQXNzdW1pbmcgKGhvcGluZykgeW91IGhhdmUgZGF0YXNoZWV0cywgY2FuIHlv
dSB0YWtlIGEgbG9vayA/DQo+PiANCj4+IFVuZm9ydHVuYXRlbHksIEkgZG9uJ3QgaGF2ZSBtcHE4
NzQ2IGRhdGFzaGVldCBhbmQgaXQncyBhbHNvIG5vdCBwdWJsaWNseQ0KPj4gYXZhaWxhYmxlLg0K
Pj4gDQo+PiBIb3dldmVyLCBJIGRpZCByZXZpZXcgdGhlIGV4aXN0aW5nIG1wcTg3ODUgKGFuZCBt
cHE4NzQ2IGNsYWltcyB0byBoYXZlIHNpbWlsYXINCj4+IGZ1bmN0aW9uYWxpdHkpIGFuZCB0aGUg
c2NhbGluZyBmYWN0b3IgbWVudGlvbmVkIGluIHRoZSBwYXRjaCBzZWVtcyB0byBiZSBjb3JyZWN0
DQo+PiAtIHBlciBtcHE4Nzg1IHNwZWMsIHNjYWxpbmcgb2YgUE1CVVNfVklOX09WX1hYWCBpcyBj
YWxjdWxhdGVkIHRvIGJlIDggKDIwMC8yNSkNCj4+IGFuZCBQTUJVU19JT1VUX09DX1hYWCBpcyAx
NiAoMTAwMC82Mi41KS4NCj4+IA0KPj4gSWYgdGhlIHN1Ym1pdHRlciBpcyBhYmxlIHRvIHNoYXJl
IG1wcTg3NDYgZGF0YXNoZWV0LCBJIGNhbiB0YWtlIGEgbG9vay4NCj4+IA0KPiBJIHdhcyBwcmlt
YXJpbHkgdHJ5aW5nIHRvIHVuZGVyc3RhbmQgaWYgbXBxODc4NSBuZWVkcyBhIGZpeC4NCj4gDQoN
ClllcywgaXQgZG9lcy4NCg0KPiBIb3cgYWJvdXQgTVBRODY0NSA/DQoNCm1wcTg2NDUgaGFzIGRp
ZmZlcmVudCBzY2FsaW5nIHRoYW4gbXBxODc4NS4gDQoNCg0KUmVnYXJkcywNCuKAlERlYmppdCAN
Cg0KPiANCj4gVGhhbmtzLA0KPiBHdWVudGVyDQo+IA0KPiANCj4+IA0KPj4gUmVnYXJkcywNCj4+
IOKAlERlYmppdA0KPj4gDQo+PiANCj4+PiANCj4+PiBUaGFua3MsDQo+Pj4gR3VlbnRlcg0KPj4+
IA0KPj4+PiAtLS0NCj4+Pj4gQ2hhbmdlcyBpbiB2MjoNCj4+Pj4gLSBubyBjaGFuZ2UNCj4+Pj4g
RG9jdW1lbnRhdGlvbi9od21vbi9tcHE4Nzg1LnJzdCB8IDcgKysrKysrKw0KPj4+PiBkcml2ZXJz
L2h3bW9uL3BtYnVzL0tjb25maWcgICAgIHwgNSArKystLQ0KPj4+PiBkcml2ZXJzL2h3bW9uL3Bt
YnVzL21wcTg3ODUuYyAgIHwgNiArKysrKy0NCj4+Pj4gMyBmaWxlcyBjaGFuZ2VkLCAxNSBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPj4+PiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlv
bi9od21vbi9tcHE4Nzg1LnJzdCBiL0RvY3VtZW50YXRpb24vaHdtb24vbXBxODc4NS5yc3QNCj4+
Pj4gaW5kZXggMTk4ZDVkZmQ3YzMwLi5jYWIxYzAwNWQ1NzggMTAwNjQ0DQo+Pj4+IC0tLSBhL0Rv
Y3VtZW50YXRpb24vaHdtb24vbXBxODc4NS5yc3QNCj4+Pj4gKysrIGIvRG9jdW1lbnRhdGlvbi9o
d21vbi9tcHE4Nzg1LnJzdA0KPj4+PiBAQCAtNyw2ICs3LDcgQEAgU3VwcG9ydGVkIGNoaXBzOg0K
Pj4+PiAgICAgKiBNUFMgTVBNMzY5NSBmYW1pbHkNCj4+Pj4gICAqIE1QUyBNUE04MjUwNA0KPj4+
PiArICAqIE1QUyBNUFE4NjQ1UA0KPj4+PiAgICogTVBTIE1QUTg3ODUNCj4+Pj4gICAgICAgUHJl
Zml4OiAnbXBxODc4NScNCj4+Pj4gQEAgLTMyLDYgKzMzLDEyIEBAIFRoZSBkZXZpY2UgY2FuIGFs
c28gb3BlcmF0ZSBpbiBwYXJhbGxlbCB3aXRoIHRoZSBNUE0zNjk1LTEwMCBhbmQgYWRkaXRpb25h
bA0KPj4+PiBNUE04MjUwNCBkZXZpY2VzIHRvIHByb3ZpZGUgYSBoaWdoZXIgb3V0cHV0IGN1cnJl
bnQuIFRoZSBNUE04MjUwNCBvcGVyYXRlcw0KPj4+PiBhdCBoaWdoIGVmZmljaWVuY3kgYWNyb3Nz
IGEgd2lkZSBsb2FkIHJhbmdlLg0KPj4+PiArVGhlIE1QUTg2NDVQIGlzIGEgZnVsbHkgaW50ZWdy
YXRlZCwgUE1CdXMtY29tcGF0aWJsZSwgaGlnaC1mcmVxdWVuY3ksIHN5bmNocm9ub3VzDQo+Pj4+
ICtidWNrIGNvbnZlcnRlci4gVGhlIE1QUTg2NDVQIG9mZmVycyBhIHZlcnkgY29tcGFjdCBzb2x1
dGlvbiB0aGF0IGFjaGlldmVzIHVwIHRvDQo+Pj4+ICszMEEgb2Ygb3V0cHV0IGN1cnJlbnQgcGVy
IHBoYXNlLCB3aXRoIGV4Y2VsbGVudCBsb2FkIGFuZCBsaW5lIHJlZ3VsYXRpb24gb3ZlciBhDQo+
Pj4+ICt3aWRlIGlucHV0IHN1cHBseSByYW5nZS4gVGhlIE1QUTg2NDVQIG9wZXJhdGVzIGF0IGhp
Z2ggZWZmaWNpZW5jeSBvdmVyIGEgd2lkZQ0KPj4+PiArb3V0cHV0IGN1cnJlbnQgbG9hZCByYW5n
ZS4NCj4+Pj4gKw0KPj4+PiBUaGUgTVBRODc4NSBpcyBhIGZ1bGx5IGludGVncmF0ZWQsIFBNQnVz
LWNvbXBhdGlibGUsIGhpZ2gtZnJlcXVlbmN5LCBzeW5jaHJvbm91cw0KPj4+PiBidWNrIGNvbnZl
cnRlci4gVGhlIE1QUTg3ODUgb2ZmZXJzIGEgdmVyeSBjb21wYWN0IHNvbHV0aW9uIHRoYXQgYWNo
aWV2ZXMgdXAgdG8NCj4+Pj4gNDBBIG91dHB1dCBjdXJyZW50IHBlciBwaGFzZSwgd2l0aCBleGNl
bGxlbnQgbG9hZCBhbmQgbGluZSByZWd1bGF0aW9uIG92ZXIgYQ0KPj4+PiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9od21vbi9wbWJ1cy9LY29uZmlnIGIvZHJpdmVycy9od21vbi9wbWJ1cy9LY29uZmln
DQo+Pj4+IGluZGV4IDBmMTYwNTkzYTFiMy4uMjA2YWZkYzI0Y2YyIDEwMDY0NA0KPj4+PiAtLS0g
YS9kcml2ZXJzL2h3bW9uL3BtYnVzL0tjb25maWcNCj4+Pj4gKysrIGIvZHJpdmVycy9od21vbi9w
bWJ1cy9LY29uZmlnDQo+Pj4+IEBAIC02NTEsMTAgKzY1MSwxMSBAQCBjb25maWcgU0VOU09SU19N
UFE4MkQwMA0KPj4+PiAgIGJlIGNhbGxlZCBtcHE4MmQwMC4NCj4+Pj4gICBjb25maWcgU0VOU09S
U19NUFE4Nzg1DQo+Pj4+IC0gdHJpc3RhdGUgIk1QUyBNUFE4Nzg1Ig0KPj4+PiArIHRyaXN0YXRl
ICJNUFMgTVBRODc4NSBhbmQgY29tcGF0aWJsZXMiDQo+Pj4+ICBoZWxwDQo+Pj4+ICAgSWYgeW91
IHNheSB5ZXMgaGVyZSB5b3UgZ2V0IGhhcmR3YXJlIG1vbml0b3JpbmcgZnVuY3Rpb25hbGl0eSBz
dXBwb3J0DQo+Pj4+IC0gIGZvciBwb3dlciBtYW5hZ2VtZW50IElDIE1QUyBNUFE4Nzg1Lg0KPj4+
PiArICBmb3IgcG93ZXIgbWFuYWdlbWVudCBJQyBNUFMgTVBNMzY5NSwgTVBNMzY5NS0yNSwgTVBN
ODI1MDQsIE1QUTg2NDVQDQo+Pj4+ICsgIGFuZCBNUFE4Nzg1Lg0KPj4+PiAgICAgVGhpcyBkcml2
ZXIgY2FuIGFsc28gYmUgYnVpbHQgYXMgYSBtb2R1bGUuIElmIHNvLCB0aGUgbW9kdWxlIHdpbGwN
Cj4+Pj4gICBiZSBjYWxsZWQgbXBxODc4NS4NCj4+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaHdt
b24vcG1idXMvbXBxODc4NS5jIGIvZHJpdmVycy9od21vbi9wbWJ1cy9tcHE4Nzg1LmMNCj4+Pj4g
aW5kZXggYmJkZTU1MDI4MjkwLi42ZmRlYjFkMWJlNjAgMTAwNjQ0DQo+Pj4+IC0tLSBhL2RyaXZl
cnMvaHdtb24vcG1idXMvbXBxODc4NS5jDQo+Pj4+ICsrKyBiL2RyaXZlcnMvaHdtb24vcG1idXMv
bXBxODc4NS5jDQo+Pj4+IEBAIC0xMiwxMiArMTIsMTMgQEANCj4+Pj4gICAjZGVmaW5lIE1QTTgy
NTA0X1JFQURfVEVNUEVSQVRVUkVfMV9TSUdOX1BPUyA5DQo+Pj4+IC1lbnVtIGNoaXBzIHsgbXBt
MzY5NSwgbXBtMzY5NV8yNSwgbXBtODI1MDQsIG1wcTg3ODUgfTsNCj4+Pj4gK2VudW0gY2hpcHMg
eyBtcG0zNjk1LCBtcG0zNjk1XzI1LCBtcG04MjUwNCwgbXBxODY0NXAsIG1wcTg3ODUgfTsNCj4+
Pj4gICBzdGF0aWMgdTE2IHZvbHRhZ2Vfc2NhbGVfbG9vcF9tYXhfdmFsW10gPSB7DQo+Pj4+ICBb
bXBtMzY5NV0gPSBHRU5NQVNLKDksIDApLA0KPj4+PiAgW21wbTM2OTVfMjVdID0gR0VOTUFTSygx
MSwgMCksDQo+Pj4+ICBbbXBtODI1MDRdID0gR0VOTUFTSyg5LCAwKSwNCj4+Pj4gKyBbbXBxODY0
NXBdID0gR0VOTUFTSyg5LCAwKSwNCj4+Pj4gIFttcHE4Nzg1XSA9IEdFTk1BU0soMTAsIDApLA0K
Pj4+PiB9Ow0KPj4+PiBAQCAtMTEzLDYgKzExNCw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgaTJj
X2RldmljZV9pZCBtcHE4Nzg1X2lkW10gPSB7DQo+Pj4+ICB7IC5uYW1lID0gIm1wbTM2OTUiLCAu
ZHJpdmVyX2RhdGEgPSBtcG0zNjk1IH0sDQo+Pj4+ICB7IC5uYW1lID0gIm1wbTM2OTUtMjUiLCAu
ZHJpdmVyX2RhdGEgPSBtcG0zNjk1XzI1IH0sDQo+Pj4+ICB7IC5uYW1lID0gIm1wbTgyNTA0Iiwg
LmRyaXZlcl9kYXRhID0gbXBtODI1MDQgfSwNCj4+Pj4gKyB7IC5uYW1lID0gIm1wcTg2NDVwIiwg
LmRyaXZlcl9kYXRhID0gbXBxODY0NXAgfSwNCj4+Pj4gIHsgLm5hbWUgPSAibXBxODc4NSIsIC5k
cml2ZXJfZGF0YSA9IG1wcTg3ODUgfSwNCj4+Pj4gIHsgfQ0KPj4+PiB9Ow0KPj4+PiBAQCAtMTIy
LDYgKzEyNCw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIF9fbWF5YmVfdW51
c2VkIG1wcTg3ODVfb2ZfbWF0Y2hbXSA9IHsNCj4+Pj4gIHsgLmNvbXBhdGlibGUgPSAibXBzLG1w
bTM2OTUiLCAuZGF0YSA9ICh2b2lkICopbXBtMzY5NSB9LA0KPj4+PiAgeyAuY29tcGF0aWJsZSA9
ICJtcHMsbXBtMzY5NS0yNSIsIC5kYXRhID0gKHZvaWQgKiltcG0zNjk1XzI1IH0sDQo+Pj4+ICB7
IC5jb21wYXRpYmxlID0gIm1wcyxtcG04MjUwNCIsIC5kYXRhID0gKHZvaWQgKiltcG04MjUwNCB9
LA0KPj4+PiArIHsgLmNvbXBhdGlibGUgPSAibXBzLG1wcTg2NDVwIiwgLmRhdGEgPSAodm9pZCAq
KW1wcTg2NDVwIH0sDQo+Pj4+ICB7IC5jb21wYXRpYmxlID0gIm1wcyxtcHE4Nzg1IiwgLmRhdGEg
PSAodm9pZCAqKW1wcTg3ODUgfSwNCj4+Pj4gIHt9DQo+Pj4+IH07DQo+Pj4+IEBAIC0xNDgsNiAr
MTUxLDcgQEAgc3RhdGljIGludCBtcHE4Nzg1X3Byb2JlKHN0cnVjdCBpMmNfY2xpZW50ICpjbGll
bnQpDQo+Pj4+ICBjYXNlIG1wbTM2OTU6DQo+Pj4+ICBjYXNlIG1wbTM2OTVfMjU6DQo+Pj4+ICBj
YXNlIG1wbTgyNTA0Og0KPj4+PiArIGNhc2UgbXBxODY0NXA6DQo+Pj4+ICBpbmZvLT5mb3JtYXRb
UFNDX1ZPTFRBR0VfT1VUXSA9IGRpcmVjdDsNCj4+Pj4gIGluZm8tPm1bUFNDX1ZPTFRBR0VfT1VU
XSA9IDg7DQo+Pj4+ICBpbmZvLT5iW1BTQ19WT0xUQUdFX09VVF0gPSAwOw0KPj4+IA0KPj4gDQoN
Cg==
