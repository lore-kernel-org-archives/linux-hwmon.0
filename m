Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193126;
	b=p9/Px0XGPTkAI/qVrqDezmHKPrFUPySTJq3pTTsNIN/a5ctaEJsrU0Soxk/L490wNBMU
	 P9VXUAWgNlCikmvTgaqfJATdFPNBgIksGuSdOgJZxnq9QSROxSG6yLq8qwc2b/x3XjJWO
	 di53sFeNdHcUdY0fD/NqkvStMr6ADMAdFOmLYrAyvYv3WORtaDJVQH/X4VJjQzOoqm2TL
	 pJYWWTnhSIunE72y8yhNZ2hKprCHtc7Q/WfR2b9Gc+sVdLX7x1SAyrDAHf7QPSRwLmgRp
	 8CP8AB2fn++O53lktk7wqfGkG0bcyyAv24Qvh/fYxoulL3v1otFKjO5Lstvps7WeK0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=JLdzuD3EmMsJh5rAb7yCbV1kDVg2pu/I2ZhfPbbn804=;
	b=Mpu2Fjfd+o6WpXj6oG9wyxsEEJz2zaLPyDjpNtC8Z0TCxkPCsOCUj19013bcy/sga3ly
	 Yp2zLNGrxsKzFWqj2cwNNvGwfGmh5/CGx4vNRLkO4XcE/6iJDCvVqBN07sabzKa6Puy2V
	 IBbYqC0Qi+MYYucoODOmuRjG1mHAQsU90emMO/GqeBEq0qvUv8TJosAQFCK29E8PjGdER
	 jgUYqVirQKZYEJX3W5CPlRhaPMmkxr1//pWIBfGFvN8Go86aQ41a85Ld9y+qVeogJvgYp
	 9i4vOsLeWZ5w2h9o+naXzvSaMyZL6rh11Kh+gLMKctDFQ+XY99mRf6TxaMZqGWeFFig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=AL64gSTN;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=TS8l6R8M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C23C606A329;
	Sun, 13 Dec 2026 20:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C23C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=AL64gSTN;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=TS8l6R8M
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDK2b382131814;
	Sun, 13 Dec 2026 20:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=JLdzuD3EmMsJh5rAb7
	yCbV1kDVg2pu/I2ZhfPbbn804=; b=AL64gSTNAHXhcKWigcPaQESp6FfC7FLesI
	4On4wuQwBNfBb9YDTmNc22uBihBr1V5pdt4HTR8pUvr4syZsr6WRvzXqte/if5mi
	8GTjUcQPaUPCKZqdGNQtBgZmbDWHvkj8+32afOEVC8IC+lHa773z8wm4kBEzZ5Le
	w7Kiv9r+hWWfmFuXBGS9bPdlWJbgfxtjhtOUEuyfuB74DISEfAJjCmTX+m5tOIW7
	6cRf6FZMopsOK3Cci3gU52f9EztrfnBGTTbRssCQhC3Ot4kPdXmB8hcznxCx08BU
	O9SCNiYKx7jjWrTxD5pgTZq/qVDQpGiFDGCzowDzjf2cGSP6aelw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013045.outbound.protection.outlook.com [40.107.201.45])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jhjt8wy2s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 20:18:00 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zHTjvi6er1QMqSZNQX9Dmyt13nYOdA/c4/0nEumqQnezfZb7SVY9nwr0P89qbzsSj9UER0hA9qrLN9OPawOwcl3pTUn6L0IEHcwQsfP8UyMrucyuoLmqwbfyPcxoA6bff29gfuUcrul8OA7CB1AV9F0ivQ/HJVs04yCJRZCprJulppCGBc8cBLHYDgfphoQLIhAoviZyoyPtabXHwYo+nn7edk29JOi5ZObUXyVVq88PHsdFogK2lu9Q30v0+NeyK5o0W5P4/jdUAi3dCH7Rwv+Pw/OFCpy1g/2fSvsFmgb70F+wBhROgyF7utnd5sFe5ZoM7OGydNsZdjQfYk55/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=JLdzuD3EmMsJh5rAb7yCbV1kDVg2pu/I2ZhfPbbn804=;
 b=bMuZBSGuBMqOe/2cWnjy94a0B6T9to4ykGFWJrwDYCNnxsO9xDj16qY+TvgZuR/d1wZ6JM3zFxNBt5uVocTwC/F/UrXnsU7SzVnhI7I/DWF3dMwqKZYb0oAUNi8+IMboxjEvSJMeVFN3FlHp2B0xW9oxTFEIXci03p2b1krKZwbm0FRaJc8AZLWiTqqMlD398Yk/5RUICOiBLcZOZ2ERoLqGKFy0J7eQfs2FpaIVzRO4B+q5E7d/YihOqtSSOdt1DO6sQ0RavX+vaKNu6sSpigbKWpZ39OcKlYZlPsV8BwiLMqnuDxqisaIzkB4XVcHA7VVACXtPTlzQYhuhwwpm1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JLdzuD3EmMsJh5rAb7yCbV1kDVg2pu/I2ZhfPbbn804=;
 b=TS8l6R8Mtuno6DVEBIGbMBqc5nVnUlVBRNZHn4SfhBkHz+rL6FpPstqh9SkyvCvu7aZYmqT14+w/JlNfGlRen7JB2CYXN6s6UScO9MpLjrtCklAJNhArtQt7A7eRfkuAKOZUzFjnUfR5LjbwcaP495FoeFBl0/YTG3dHPcdMDOg2SfG/dDjU9Puud4j4ZkTCrr1cP2oM4eYIrSWdXvms26aWnry//SU7BEpeldwHqDNV4TxciIrzSucy6WHIFS3VBcIf8v/gdk0MuU/Di/DWoI2KkACO0GCmFhE3hSLNAvvjhIcB6xD0pkNGtlZSuW9SIkTEr2Z7GGfN93AU5Fpu6w==
Received: from BN9PR03CA0646.namprd03.prod.outlook.com (2603:10b6:408:13b::21)
 by PH0PR05MB8432.namprd05.prod.outlook.com (2603:10b6:510:cb::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:17:56 +0000
Received: from BN3PEPF00022BD6.namprd03.prod.outlook.com
 (2603:10b6:408:13b:cafe::af) by BN9PR03CA0646.outlook.office365.com
 (2603:10b6:408:13b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 20:17:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 BN3PEPF00022BD6.mail.protection.outlook.com (10.167.248.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 20:17:56 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 12:17:55 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 12:17:55 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 12:17:54 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        "Charles Hsu" <ythsu0511@gmail.com>, <linux-hwmon@vger.kernel.org>
CC: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <linux-doc@vger.kernel.org>,
        <devicetree@vger.kernel.org>, Debjit Ghosh
	<debjit.ghosh@hpe.com>
Subject: [PATCH v3 0/2] hwmon: Add support for pmbus mpq8645 device
Date: Sun, 13 Dec 2026 12:17:44 -0800
Message-ID: <20261213201746.4057929-1-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD6:EE_|PH0PR05MB8432:EE_
X-MS-Office365-Filtering-Correlation-Id: 5abebd82-8681-4e83-c51a-08df59562ccb
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	usE9ylcFKGCIDmMrtMgLzyWPU71ED27nAfvMbCYedA8OsP6hbdBU9NTUkVdlZLwf5obRJUkZJSvvGBJS9Ud9xRFFZ5kXCaj1gd1W2Sb3SUp9i+0WoY8YYAS1FcNs7Rgi4040v7H8MKCTY9qdagEJMXQaV+xlumNmnXgkhfpJxDobQoIbMFLbpQY6outr5dRZEm9hGCJpkmr74PaFOSdlc8BHIV6q3ojejfY45jmbpJaiRH9JC63mMUdV70uX7OSA0R+R+TuALyCzqMS5be9FcknAB3PYR5nqTuimRXhrFfAHhinZDS31VAl9DU/U+je+0ZD4aF1aS9GgykSPwPdpvY2kDlz+Fh7BPHQHEuaIigeAEy8CwxPNJ/VkY3sl5r/U3dv2vDXCaG6DzsgtiWm5IOV2ou1Ns4ogAE/sSPYkJOG0n7aoFw90/hW65v5Y1v2US+a8heKl15NMkaWPnWmU/eWIjemdVx7I4wpJo+Ezf+wE1W4Bv/HtlCmdo9fyEiTDwYIORs4N+C1DPfCEO1DCMFT7fldbM9sxOsZ4jU/QK7ColpN+7vorUJPyXe4e2CVGYFC40Qgrjs4xyALyrgbgi6CC4j4+jxCcABO3JOCblKo1yteMIcZ3SjfO6q3cTikLh7EFbSjqFg3S9oCH9ZPpsw==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	izD8M96BaPplLPgzTPRQhuBo0mMmUTapBoX+8ENdLr9uqX4993W4ah259YesmNjpXr+Kk1JuZWASeCifqucHkSc+3xOhM40WafC+vhO52WPNEQ8bZuubHrW48zjJHgMLkbkJS+fMHMBVxPL5VhtVCOG4/zpYjiW0e3Hxyc/OodJ75gequfWlgjJCfADczv8HMYv2RuEOLKYFFNIuNq9+vwlNpIQAynJTdtRo3DP4WyqS9FAIfSrctlrn/mc1gpfTPHphTYcHlPDiutvJceBPg3khhAvBaic3BZyXBowbnuynEMx1GUb4tNU+HjivutJ5J85qpsOs9QKOIU36ugQx7hMAWcV5sAxEdKBtIHw4OiJ6yK4uXw4FgTFlKVVAxra2MtIbJEtw0y7dLW9GKb/feddATjQIZI7Fnof9DZWIiVaOoaAcTyHc8QZslutESKbj
X-Exchange-RoutingPolicyChecked:
	Be7NM1NGqTJjxeUMsI/2XaoUG3sQ85f43nWIYBkAzNd/o934QWb//B+hWe9WHNZTgQJyIpQzMN4jjFpaL7rfN27HuWXeijf45CgxyikmKuy0aOqHmBjaTtp4/rvixVAxkg6oj/nunraDqPo853x0XBkvfnDPus3r59vGRJ7z4FdFCfu9slcXgDBCWJKV1z0XrchFOMGNtOqx4VUYC12W6sZD1A9+IH2Unke9d785X4yKRIKPXmGeGrraJYF+OHQBR4TlVlRywDA18hTnKQheiFBDkTza21s5bx7JV/xTLrdxTlkpJMvo94b77l9B7qabUBxDHfygkc67q7Jo8TRKZQ==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:17:56.2142
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5abebd82-8681-4e83-c51a-08df59562ccb
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB8432
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3OSBTYWx0ZWRfX9LSnncfgBtG0
 jx6JqM9PcLzxKFw/XqPiPSyR4i7BXmiTr36lQlcUzO0fs3nR20jCxdZ67aM9h3JvR0jJtd6tXYZ
 fJIFUP6MSB8bwv+qYUQFkEeshqg4YCA=
X-Authority-Analysis: v=2.4 cv=fLasTpae c=1 sm=1 tr=0 ts=6b1efd78 cx=c_pps
 a=IhFJ2QRitvxj7yHj5jvJkw==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6_mrDcixewTG61oOsKN3:22 a=oOyOvuMWAAAA:8 a=MvuuwTCpAAAA:8
 a=q9umHN7tsHjwQGLGY4oA:9 a=G8TaXjCCXnGpTNG3tzU6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3OSBTYWx0ZWRfXy4FhPaZEk5GT
 jsKEYq7P0jIUcmXUs/lTH46cOw4iBYzpKp8LmNb+HGK7AHbs4Wym6HwBflHaMRFZKNnmPClJO4d
 Gbtb9CjBZ5LgRDOhndWZnO7InKwzvQVcYSvvWbbpMxsb/IWqnbq/9HpuIV64uboKW2TvH0h6ndl
 buVBDZqGr4nJHB9N5lu5RkqispjZ4C9PvYhF55w3U/K0wo6rLD2KZxkaKIk+QqGN9/lJ4suxmuG
 7Wmc+mq3I5l3nZJHXNRAaDmX94aldRAS/TnuZCXLhQThOcFk2MOQEdl9gNXuzJPRQrkzWg7gI4Y
 d+SEBg32UHIdftGgdO79EuxTwHJoKFUyqzdxLdDf1MW64w0HY8XsR7bPx+i6AiK+QKzxx0HE3Ou
 XFRC8wcsUTBvH6fTCwsftjySCiYjOmnkwZgeTbBhTKnOeZWu+ZeVkVf+BBYm8PqAENUZV6hsqRL
 EuANNYU2P4sSWfnxlag==
X-Proofpoint-ORIG-GUID: 4A40-mqX3QT2MNd_tOg4mN-M1Xfds_Ee
X-Proofpoint-GUID: 0hLRvJEI-S2NAk-Irdz5dMwGil974J1e
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130079

From: Debjit Ghosh <debjit.ghosh@hpe.com>

This series add support for MPS mpq8645 device supporting up to 30A
output current per phase. The 'P' variant is PMBus (1.3) complaint.
The datasheet can be found here:

https://www.monolithicpower.com/en/documentview/productdocument/index/version/2/document_type/Datasheet/lang/en/sku/MPQ8645P/document_id/4944

Changes in v3:
- add note in the dt-bindings patch description to address Conor's
  feedback
- no change to patch 2/2  

Changes in v2:
- re-ordered patch set so that dt-bindings patch precedes driver patch 
- no code changes

Debjit Ghosh (2):
  dt-bindings: hwmon: pmbus: Add mps,mpq8645p compatible
  hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device

 .../devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml       | 2 ++
 Documentation/hwmon/mpq8785.rst                            | 7 +++++++
 drivers/hwmon/pmbus/Kconfig                                | 5 +++--
 drivers/hwmon/pmbus/mpq8785.c                              | 6 +++++-
 4 files changed, 17 insertions(+), 3 deletions(-)

-- 
2.25.1

