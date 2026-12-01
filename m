Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150393;
	b=M6mgo/ODnM3wYi8UL3370sScdAgOZS4k0Ocg0j4NZuobVwgfV1gTXPgw/RsKmFJDCHnR
	 A/KggVXkXVqUDDXb656PfyBB7mXfTqiNHhm2d79W056VqLr0JwM1CoM6HlrEOC+PXl5MM
	 DqQniOXnIZtK7kdeJ8y0FJ9RuEGHaI1gVm4rNepuaKhv63Vpq/+UuvfPeUEcwT37tdD14
	 OB1aP28K49iKhpFYDBlw7tirhv8WCHYZNKkznZuVFXhycSEwcOf1O/boH5kAN8ob9KjrR
	 KCciVbgM1ZvdODCyu0bKwuotGG9rB8hYE3HXTGVP5jesKfZKTCcrHm/igEjkZzW1flA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=ohMz3zO+Kmz8zwbiHziUH5Q5GNIvm+gSbGNUXM7yKyk=;
	b=M7Qq4lo5qjol1szywQhHHY6UQ8n8/9vsq6b1sHAJh35cc8S16I4gYjUag2llIEu+XWBi
	 qQQEs7Der0Rb68tTyVl5Yo5Hu5bJf+Gk8w10ez0pIVc8eE4Ojw9H/Oe8US6Fwtz+H7q59
	 Zoo7nGhJ2modBf2Kor4Rge7oSBgApYVgg5BYZ1KsVT40zfRlhFyO9EfP0IDaVIHwSE3nj
	 v47mOTik7Zlv13pMP7tLDPpYrIljLuVmBNEWcSxrlX5k9jnc5Svmh/hYOycgyND0OyzOD
	 EAawrNAXOVhXus61o+Igs8sLi3N09GM4dd3riNVIOyY1k32F62rFms/1ZENVvreodXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=TK8g57bL;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=ieTtXQH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31229606A320;
	Tue,  1 Dec 2026 18:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31229606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=TK8g57bL;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=ieTtXQH1
Received: from pps.filterd (m0134425.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G2HFL516141;
	Tue, 1 Dec 2026 18:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=ohMz3zO+Kmz8zwbiHz
	iUH5Q5GNIvm+gSbGNUXM7yKyk=; b=TK8g57bLsRnqrrngOqkPVReuuRJ2Hq+mSE
	9NvV2sjorRI9SXJfAmdU+QWqgl6xBQ6tQ2A2MTpA9iLHY3KfNbZ/zpzs07QLK9ec
	ckaWCPsxDp6SL852FuGJ2QA98p7i6ipVn38FC+b52DoRmZr9hjqDkD2lI8lzhaAf
	xW5y86lYGV9QzuD51w8ROOCFa4421i1zA5ZPeDotBrBMGT9bhm2/mNv5hpnnzYya
	ZKCVnc4FEMcnoeSBbDmzv4jJFlQ+GEK36znIc7BrRJf3gPgMP15jnfd4wyq7tD22
	2Kiq8edP02dMijy2J79MxEwyhytN320KUUSLyJI5UAABMRZJZPXg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012017.outbound.protection.outlook.com [40.107.200.17])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja19p2gmu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 18:39:07 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dHIuFEpAKOj1apYHZp1hesnLMkiFbXEPMo5smSGDOKOYGiaWJwrct9IGdKSaJsmjk8WUxpFAm82Z7CZsdLg/6i3FH3EGbtY7X3VMDsCDLb0twjdSXNbLoUGSWQ9EgceQF4pEKZzDx7k3YbCnF89UtW0rupEVhBm1Uwt71BlVlaSogyqd8FQXFZXiMDN0AYK9c5SIgdFfhGBhCzvnu/5Rfe0ryeRd+BmoDlhek5QcEmf/MzDeLh4A2GTrorpbMaOlXG1Yuu0+7dxyBn54jWYP24+lUcpxIBDUKOoQWPOzo7gPe/20B/kMb7n4gBY5CqFKTnS7fKgivqvzEIrqz+Agig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=ohMz3zO+Kmz8zwbiHziUH5Q5GNIvm+gSbGNUXM7yKyk=;
 b=JgtslCBksvdPFlWhIQnaay51eRlmu0zeAOHg6QNM0LxrCUqAc6jM3WcziwFY3a+SARBUEEr/BJs0qPOGaS61OoP+0ov8p+jabFwhXPT+tBV+oKAeVKgcVp2U9LVx+zq7ECebvjb29Udt0kMChi40zrKisA7KEBV/ip5MAoB9Q1FHMp8vnhSdGubwHlHsCgbov9xVBI4aEt7wKgZap5Rw75KvOIAuFUWVDHb4eHMyyZr94pRvClLsYIpnWUkeI9iPXRNCefeyr1jPrgVIIIEkSzBC9JbB/jKjpSIOY5++EFzENs/VX6PbMS0x36JusJh9mRvRc5aAg3f514/CENx7Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ohMz3zO+Kmz8zwbiHziUH5Q5GNIvm+gSbGNUXM7yKyk=;
 b=ieTtXQH1gwejCGhrMFPZMvP0lpvbXC5uxm+udzy4EK/68p0E0rfsCEn15m7Q/SCtQB4/CjYl83jqfdQfWITFPYjJs1dP4q4XkvuGkmxWz44dyM8JlyPq/xlzHJRBAOmaQadnBmb4N7tF0KKMxSq1a2azdD8aJHK2mIQq8ZPDLcDNIOIOebNeTFrIISDKEf5H3NMRlIFVdvGiF8/WOrpHcQU9dgpxoyAJ+z7srBlJAsAnXyipnewgV/Y27l0478X1VOxpjrF/CxV0uuhE7IT3RwTC4JYJJKT2uP6k3BwnfxuuQjF1JwogqpbpBVQ8m1L7/NTlamwPYPjWVpfO8z6NDA==
Received: from CH2PR19CA0017.namprd19.prod.outlook.com (2603:10b6:610:4d::27)
 by FT1PR05MB999139.namprd05.prod.outlook.com (2603:10b6:170:13::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 18:39:04 +0000
Received: from CH01EPF000BE946.namprd02.prod.outlook.com
 (2603:10b6:610:4d:cafe::9f) by CH2PR19CA0017.outlook.office365.com
 (2603:10b6:610:4d::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:39:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CH01EPF000BE946.mail.protection.outlook.com (10.167.244.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:39:03 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:00 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 10:39:00 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH 0/3] hwmon: Add support for pmbus max20754 device 
Date: Tue, 1 Dec 2026 10:38:56 -0800
Message-ID: <20261201183859.2704824-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE946:EE_|FT1PR05MB999139:EE_
X-MS-Office365-Filtering-Correlation-Id: e534ff28-bddd-4e88-4b79-08df4fda5fd0
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|261021121427099003|10067099003|56012099006|261026140227099003|261026121527099003|261021135927099003|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	t54XpvZPabYMiO7ugU7TbLcLaBWxvCGvOYValYvSVzBLoWInWYdHfgV0S9DDa8ddTiMVK4Y3z5/hjPcjGAuOg5Q94kwd6Tde2hE7ohQhs/sAv3AMc2X2sQbiqGXB0HORsGxO9v3SHNGfR54FfSNcgnJtJhzVmJNyWawgBtYBUgRbLHeLAXSDj7KgvRzj+qBKXPk3BbPmXJJ3Dxq+CsM5TtuoIkqsCE5z+EuvsrVTMy62h/Ezz8LKiuT8ISXPGPSRpKv86OBhhoAjUBhyUvj+AGDhVG+CMi24Ttj3pxfHtE4iOfWSMbJ0wtDBMW3+ANuV9UdbFiDjuSsszmmG+LlzIsDrlPwwcv+LgzZX4yAysCLzPS56/YynVTy3LHyvEosmlgl7/JFsjIpikDcDmw5yeN2wE9nKRn/nzXJ+eaN8P3dFAH9UKzLfJmqScYVS3PceltPDoGsGP1GWy4rgQiyzRVZQT04vPcI4mJZ4eItuKjZAZkT0zkRMfKgXKPjwae0r4sXna5noq1vDZ1mUPHFHHum+778CuxL54fdxJLTFaNJOS3rgY9I5PSIIADnaAyzxCw2OLxO8hxtq7g+trMUPpJtC/QFj9o94oeoxUGPJMg2kF2WAD1xFkVNFizbk21h2BX6NZGh+EcGYQ7/C7o5PjQWuGjxy3rinJlBSipwrJdI=
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(261021121427099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261021135927099003)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261009223027099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1o4TW93Ob/6h36oGL/OA7XOOeZhIdoohpiDsg1LBhwDAS2WduUEldyS5IedA7QZwXR4JPSx6+E649PoR3UmZjbvBi2ivuQ3XdhG22OI64WFyArhR+4lZtNTE8wJj+83K368DLE9WkwRIiRXDY3rUmIV0MUZNoLWjKuSq6L71MBx3ETX+DFPz+mVV347vgat6p1p6wCJ4jMuuBTY/AZjpCADsxDJH7I1lQNNtbNxBdezGo5PPPsW4hRWwuNyTSNxkF+v1Svcp2pLXefyTWQ0UT1uDu1wChKwODXe1+vQrcuDpOxM5ZGmyLO5bZAiPuDZm0+S2XV/KQJ/txICzmjojXeno3NoobsUlsT2xEuiprQbARrncjNmTNiXkFERugOK++bNmv5J9NUyEAbLcWmdD44kcNWxgFA50Vis/XDwyk20fSwXdBTG1A8r3P0rv2d35
X-Exchange-RoutingPolicyChecked:
	khz02SzhZV8f2TLOolCQOsKrSBK6xULRzSrDzxIwWfMV0QoQvquSXVlTRq8QLXCIMbJFoSbAmNuHi5r9Qp+XcAOYsAwjHxPirUQGwulTTJkmE7xJR3ArBA8Zdc9L9bHTouDvq8srX1afkSJnCiNc3k1gM34njWvI5X1gW7LkYmijEgIAqBJG8ugxBkHDHr4kYw+PfcDQ/uXtuPzCHB9HBT9V3CTCdoKu1JZK7onIxZtxNxFBAybd21070lNrOI1C+2ATHokwEPNRoZ1rKfia8oEaAcvOm5gfmHiafpuoa6fMOZqHOiEgj9y9LcBgqtdzVBn35SqbhoyeKV5PyRulqA==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:39:03.7799
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e534ff28-bddd-4e88-4b79-08df4fda5fd0
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE946.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR05MB999139
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX/vl+rTR0Tqkf
 Zb8EhljhkzHdbKXt/LJfPmsxSqve2twLZByEwydi7iMFXu0eUUbGiaAvgfhcRoWDWftAG9F7FiQ
 CdA0xbrfYzyIOPCxYOMQSzj/CIxTD6PPSorN74ehLGEoTaWrze9OrPwhno15EZTesdiKvIBgwgg
 fogjzqxrsi1sH1PCswIv+t9oZu1BGW/fn3mCbD5lNW+2Zwdtk2vpGVTFxjlhalD8KBvTbyqRpu0
 84e3/1t3KxJOKjnNuLjR0ZsiJoKwfW2BBPvhP/lQzF/j09oPlRThUbcsV4qyxxYG9cZxUs6bd9V
 xu0dWgMGz4o2QDdJhu0aTobT15txf7GCLFxuJfUmTtHLoEbMOpt/NTgP7bUpe/SYX/Xszk4Vq+v
 Jojo91wJh5GSv4wVEoT2H5cXg0rpnTfI/L5XJrqSdWY4ulsLRuauU0DLdYN1MZ0E570MCWGftS2
 MlXhSS1SC+nQFKqrPlw==
X-Proofpoint-GUID: DFcRHOQy90NPlD5ULSuWdnwpcp3Ta3jQ
X-Proofpoint-ORIG-GUID: ccy1tO8EAL2FzOgf8L-ixH0sHTh9WBm3
X-Authority-Analysis: v=2.4 cv=FJaOVOos c=1 sm=1 tr=0 ts=6b0f144b cx=c_pps
 a=Pcpo/nSjxNMkuCW/QO6CAA==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ZSrvDirOKP4VPF05hnFf:22 a=gAnH3GRIAAAA:8 a=MvuuwTCpAAAA:8
 a=Kh7bpt66LrlP_90hgmQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfXwceq0Yop+Zv/
 xhk4SEZmNjRtTYhhh/QIF5WYLxWe+hI1vpms7iGlGLURqn9BpTatS899gYCSvmKNCYH1iig4/Kn
 M/vtOJ52NZPfhPk+Pdan8Tfd3gvlr7Y=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 adultscore=0 clxscore=1011 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074

From: Debjit Ghosh <debjit.ghosh@hpe.com>

This series add support for max20754 device. max20754 is very similar to
existing max20751 with few differences (details in the code). The
datasheet can be found here:

https://www.analog.com/media/en/technical-documentation/data-sheets/MAX20754.pdf

Debjit Ghosh (2):
  hwmon: (max20751): Add OF device ID table
  dt-bindings: hwmon: add maxim,max20754 compatible

Georgi Vlaev (1):
  hwmon: (max20751): Add support for MAX20754

 .../devicetree/bindings/trivial-devices.yaml  |  2 +
 Documentation/hwmon/index.rst                 |  1 +
 Documentation/hwmon/max20751.rst              | 10 +++-
 drivers/hwmon/pmbus/max20751.c                | 59 ++++++++++++++-----
 4 files changed, 56 insertions(+), 16 deletions(-)


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.25.4

