Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863338;
	b=S3lXHhXECGI+4TR5Vi9XCLrGfW01TOO2b32jp58m1zHmmMXVCEU268ERvZwACpulbr40
	 tW5QJnoyZVD7MsWaAQNI5UJQC9PUJJYTfh+eR7swTHNSgNYw9ldKpO9dDXyRGmSMV6ASL
	 6yKvxIuq/Tu7sSCDLeFNFommNsiqWcLr22o1xugR748cMFTR/7sGZ/8X0nzdHt4y+hr5j
	 FdZYOjHyjwIzXvl5miiMW8xY+qm9O6+jKoPO9DHYlUl04wQ810YvhStzncn2P+3oRQC3Y
	 dafWls/kmUngizg3dEQyFeee87J7P5NdLB7NqjcapZ7VNHYPCSLP/A4nwWs2dH95iIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863338;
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
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=pRD8A9JeAmYZI6sLUKw3V8RCrWuMivWthbTmg09hks8=;
	b=dXLXsn1KXbb7GKzdvITnOgSTRp4kqqN02U8SEDxQXQeSMstGX5zlSbUqiyA41zm51b9r
	 JA6SGMgZ+WjQPkARStR8uRbaKiDAoD7Amk/DpPLKBx5+vZaiUTbJZ3T1XC/kSXm/AFNya
	 ygth6OcJVE4V6c/Nh/PS9mYcHF5EbSj7AoLdrerpbcEqwAubcRZx34NlQqZIh2QWj5nq6
	 ClgrljovCh3cFq7Xgu7zE5tFznXzDo+Ar/LIEk5ZIYJzMoJxvLfG7enZzkV1HlKvnqU+a
	 wljgdoSD/lnjmAP4+5mVZcSy6z6bEKb6y0m6rJ3bVTi39C4rGAT3t7s2IyptrsfvwVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=ZnylA24K;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=Iw4l8txP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEAC606A31D;
	Thu, 10 Dec 2026 00:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=ZnylA24K;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=Iw4l8txP
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KYKLl4031530;
	Thu, 10 Dec 2026 00:41:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=pRD8A9JeAmYZI6sLUK
	w3V8RCrWuMivWthbTmg09hks8=; b=ZnylA24KYhpqE9kc2+AW0TNaMcC0cURIoa
	tbAMGfgTkp5+9VnbTlh+sFEEdR6NAOeKRu1CBztv7LF37ut4oKA7q+TTJIq2iWWr
	B1d51ULegszfIgb3wFtHajmlHhQ3e4PETF7vdrhEF6V3h2aKfNuqGPWg4d0o606Z
	WxgZla4hLNUI2bIVYRFQadCYhZrObHGdRdfJeZKlnQw7l9rjefr8rPbADPUp1Tgq
	rm5MpUjWY1oTQSkAk/dL2Ufu5cNgx1/j2J3JakJ8BgWX4r56wDa3QAsyXLAq20+u
	HMx6Bnbg+jtS39rf+fpK7nCqriRFTzN0yrUmEdbPnaDeCU8Nh3/A==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010036.outbound.protection.outlook.com [52.101.193.36])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jfe522xwj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 00:41:45 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F3SMrlFvlb3MlQZDFeM/PUQ7mlBRYxMcRkKZDcEM0mrHGAmZ4wgIIAoKwODNkJoVS3mpvJ8Y+0o0jvlg2L1/5wkA9UNJ5Jru7RznukUDXQ6T1VuigfnqUx/0q3gFKgzv1cebbJ2MUUWGVO52KEkWS5fz87aYi8Ce+PZjOz/ANQGmdNTIYwuwtLwARCGTAoCBii7m9rokRDudLM2r9ltoJlF9w+2qT/CGHlPf0b5rYWKihSsgL/AsqPtgJSKbgy68wUFdq9+JJk/3v94eKKslxr+Vh3+KAT474XpVM0OWqXfdvkMoxxmajm0CCfOXDcLUWksWZmtp37zDXCTHouoz2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=pRD8A9JeAmYZI6sLUKw3V8RCrWuMivWthbTmg09hks8=;
 b=LD2KSbIIl+BayNzbX74GiyFJ12QVe6nhaJitkbeaIlJA9wkBHGLC9OZpnCclYlppcdsB3jKIfOQJq6EqcplhQgjts7HkL0dFj8CaSgx5Fu1GKzRcmtbFUIhhThGHSQ/oThs3LOccNA0LwSdDg43f+c735pJS//asiehAIPOdzI47LhtJhwJaiRFUHxap0tTPdDdA7aEPt+3bIY+SPFw/di2f0Fs8/4CDNCVt7aJRWsT7Qpp9oSqo6bG5ahQ/7Hg157JfOnotcfHLZwUfsJgVuIM5tQaSEKfPKDrcx9pzHWVIwKUJquwSRsChDDwnUVNIWNAiLQtMsg7cVPN5b7DK+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pRD8A9JeAmYZI6sLUKw3V8RCrWuMivWthbTmg09hks8=;
 b=Iw4l8txPkq893OOr6QeVtXtHhzfd95gHw7eCU+nP4qsMQTgJOoNtfMumEuMBWqY8g0TSbHfU+EPu9Ok4GQbIgw5tvEL/jsG234/nA2h5n4yIz32/RSkmqAs5p4MnQ9fY1oguhgwXH/UV+0RB95yBzr+OyXLlV+JRS7s68Ihz8XYgn8OJzb8fb6kaz7y83M3OqeYHjX+xeO5FBRZ9Om0DFUp6LXJxLATjwg1mulr8AWmIN2FilsVHmebjbeW3xEBuXQeJhHcZAVGUiUKhRdMWW5kMylA1eaJlVPmKovy0cEqyMvma3JySfoye9BRMS1/nnAAqfH0y2XQArTSX/cT92g==
Received: from CH3P221CA0027.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::28)
 by SJ2PR05MB9634.namprd05.prod.outlook.com (2603:10b6:a03:4c7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:41:42 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:610:1e7:cafe::3b) by CH3P221CA0027.outlook.office365.com
 (2603:10b6:610:1e7::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 00:41:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 00:41:41 +0000
Received: from p-exchfe-eqx-03.jnpr.net (10.104.9.50) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 16:41:38 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 16:41:38 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Wed, 9 Dec 2026 16:41:37 -0800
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
Subject: [PATCH v2 0/2] hwmon: Add support for pmbus mpq8645 device 
Date: Wed, 9 Dec 2026 16:41:32 -0800
Message-ID: <20261210004134.3463111-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|SJ2PR05MB9634:EE_
X-MS-Office365-Filtering-Correlation-Id: 8647d9d9-2969-43d7-3e46-08df56565bc1
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|7416014|1800799024|11063799006|261009223027099003|3023799007|13003099007|18002099003|56012099006|10067099003|261022075727099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	6mDlJbrljp6jsHF/Sqjy3f6xWbEC90ilNh2BXVElyHXQ6wGcX0yPzl6GR4qOcOPLe9H4tFRxvp3L1sJWkG1GUi3VdAml6plvuY2K8f9rmwrKsOvZoJTwhNBiX/22fGay2F30ukB977iF7/yAIuJKK8QVxpGiQ+6Xk3RCadGxCGBZyAhQk8bHnEjzs3BeD2o3SSi9za1vqH6o8tFJQHThkvHdFHBthFBFxoXppJfnBzdMROwQLoYAiXtIZIDWIgplqJfmewmBqrEstev1Bk8ZzaDEJT7WsSeM9pxMp3V0VoUmyByqXFW2gq5veP9C6qFTxka6es4pTZVZp468fELJ7uahRcM1Nmz6tr9+/XV6HyYVp+Yg55F/6+qubfTlxQehGC0Fgo2NTlp0XiZSrQzcOVL2cGBjRZYZawvVFc0h6uQWvbVPPFZ0/NH+9PAEa93d9eryJSSpOjPiC8n2jIJVs/uwm0+CtOSRD2F+KnjJd73K4tL4eq/6EIgFu7LWT9thtTIADqroQmTBFli8pcZJ3A+BKggY9cx/XqAMdnro/1NF5b06pEDAkiAq77dWP6oNr1r+mm0LY+tafT53qYIS3FkQt02DbOsbJJ2X4+y7uZLlNwJIXW7yS7HY6/VnmEJ2Ws1Hi0eldL3gdJs0/OREQg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(7416014)(1800799024)(11063799006)(261009223027099003)(3023799007)(13003099007)(18002099003)(56012099006)(10067099003)(261022075727099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pHFSipRD1zcYK5HOMpagIfWJGZA0uA0SB4Z5JqdoVT7NwULZu8lJcfP5lcTM2yspHms9APjk6sycFq2LIqoe7QEfmCZkXeqsnrXSPaKINXhwzfvKX8Re9/LwsXRc6TXEW0sjSDYbJuAHgHdFEFZ9UozCxelqyDy8qbQhkfiHjzZGWcPIebGdUHBgJb63tjWtnv0BQ9K2xnu6ZOTMun7Tu+VReic0v8PMJKBfZ9KELH7L2/OC849cUJ6tTSHAtfvOP0nQ51ErEexXDMlX4XxXtN1qhwXeGt3UBugExXZKkJPh8hsJRiV6DHgCYMuhx8ZUdH2CO94Mv+qmN2yxxZJuiA6EABxhNcfOvqIFRSd96WefQ9vB/R0PzlM75E8+SJ7z2Q6LmCFFEhFt5Jn+zw2xXj0R+k1pRGWAvfQpq69hWjW4RXU6DU5BauROCfKq9D73
X-Exchange-RoutingPolicyChecked:
	F2WSp8l+/GSNgmRF3XrMkmq/1Zpm2aW066dtRTZB2bc1IweMlOzo7xqgyQUe9b5FkZLbISoDZfwXNkuj1R3I+0NmnFLeFx7o1/HlsZQ2BClyzCJPtvkFf/QvHGZv29jJ2+eTy3RodqrauTPrDubdjt0fiWiMzx8lQfZ/5WAJuuJ/lJZhGGvNIUADpu0E/gaCqiUfKVenEc/FGeOPGED7wj7XKJJyYIhtsxg80J/L1B1Fwkdgxgsuviwo+bBQQL4LBgpTJ3dvUDg1DU8afqQhJ8Dsnlk86thGcBjd0beUsYG4GEU6IsQtJTEXt4KHZUi2MxBscvTr+YIc9HCW+e9kwg==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:41:41.5036
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8647d9d9-2969-43d7-3e46-08df56565bc1
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR05MB9634
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: gK5lDI2_J6PLjBIXL-uVPtzK4NZkKBXv
X-Proofpoint-GUID: -EKCQm6S3Ej_WjHKHXiz_hPr2GLksF8_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfX5tgtnKDBwGBm
 d1na/MucCox7/nmRkHpAC2Ab74vOEiUD56BKjaPhtaeZ+kK00bwHR6pCmKs/5nwPapzYxb4LvBF
 fjkXwHXDXl8bzz1JX7gP0QmxCprw+xpUHqOyqhC1l19No12Y1yqPF4g9RByVhX5k8tTe4P3O7Gz
 8e7FrzTVDczzGK23evNR6k+YS0hMBxHMEyMXZA0xgVZPJjMchYdlQg6gXYw/o5Z0tdD8tJdi6UX
 N9+A10r2sD3HeH5V/wEA7D3qb+S0j3gZKcw+gxyIsBEwtcVqMuzitMEByswI9x6RtEPejtQrP/X
 BmhBD/gy4H3JXQP/6Fy+avQ9gW4l/RDLgZM3cpNtYjbCMW5T+NZ8m15t0yHW3e9VokbVYcJq5ES
 To4MEC872Dwb9xDuCWkRqdx34yJEyB1zsMfxhRE4WrxM53Jo99WA/+pH/T58YYvIA/RGCCu/Yws
 xafa4dLPAL+mCK25n1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfX0lK5c6OZSpXd
 ZlbrM3z2iVzMG6LRnI2CyQomGVlpe1tAANnGNjhEmgaMQLfC1D9SWAnkux1NTFTOhotyoL1VZdi
 PKNYEYT6i4n6Xj0LgFGn/HOxP5pVRIU=
X-Authority-Analysis: v=2.4 cv=Q4NHcI2a c=1 sm=1 tr=0 ts=6b19f549 cx=c_pps
 a=VaBts2rfnB/nCs5PY8NajA==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=oOyOvuMWAAAA:8 a=MvuuwTCpAAAA:8
 a=l4vcwWV4_aonDr0aqowA:9 a=G8TaXjCCXnGpTNG3tzU6:22
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 malwarescore=0 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 impostorscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100001

From: Debjit Ghosh <debjit.ghosh@hpe.com>

This series add support for MPS mpq8645 device supporting up to 30A
output current per phase. The 'P' variant is PMBus (1.3) complaint.
The datasheet can be found here:

https://www.monolithicpower.com/en/documentview/productdocument/index/version/2/document_type/Datasheet/lang/en/sku/MPQ8645P/document_id/4944

Changes in v2:
- re-ordered patch set so that dt-bindings patch precedes driver patch 
- no code changes

Debjit Ghosh (2):
  dt-bindings: hwmon: Add mps,mpq8645p compatible
  hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device

 .../devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml       | 2 ++
 Documentation/hwmon/mpq8785.rst                            | 7 +++++++
 drivers/hwmon/pmbus/Kconfig                                | 5 +++--
 drivers/hwmon/pmbus/mpq8785.c                              | 6 +++++-
 4 files changed, 17 insertions(+), 3 deletions(-)

-- 
2.25.1

