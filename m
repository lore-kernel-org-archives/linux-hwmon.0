Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863338;
	b=cKSvVeBkhcQRFEUiXYfR7M9GuMjbmag5YXmFg51h4IHXa/o3yX0WIZ548xNvrhEv5bh+
	 1Q3pNk2OQpqrzyQamRr0E5DuBAaApmpTc7ZJRPvXQiqlIkPRL+b22s3NWKtuef3I8TZkW
	 MiwEXqw+0FAIJ8D6VnA3ZGAm/1JE11KO24xbJQjvx1rHeV5VhwCMt2SgoThbZ1TenZgGG
	 LQ2x6Szg5Uyi0FdKZrIp2nclSRm0j+waUdN8uL8M4FxYWXZxg0ObY7uoGAvQh0+otIV95
	 9vo5YM9RwA/twHn96ke03T4n4Ry0he39ajLWLqhTA15c4aDdQ3ZioyTgV5UsR/8BYRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=7cXN3tHF+07SoOtY01ZiNDmky8jZ6FjyutkpEihTs0k=;
	b=hCwwvVt9WDr4pURIlZ2ivMm4t7fZgb6lPuzflC1DEsVvpT9rhZuVF7VJG0TR9V0esw/o
	 AMxG1KdWmYYJVeFI1ioKhL4lKpW2qXiQ5dqz6og6rhwKKs5AehA5XDZmFAApIIoOeJK/Y
	 xSaqSC/kCtFiT+M1oKo09eCk8zvatvmmheBJYaTNenf/dvWr0uCtcCWD/fz+t/vlS+JVl
	 t3q+MKEhvPAYfos5pM1JxZEjek4c/TRSEnJtls90MSqUNIGoGOM5gsgYcs+PznloqFtzg
	 lXv1tHM4PPvZXTkT3/KSKYxAob9y0Rf4qhZcZ+ptxZTUuHej3SGiZrl16uWMDL6Jj4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=diYm1ENk;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=p7bApkIG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE1B606A31A;
	Thu, 10 Dec 2026 00:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=diYm1ENk;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=p7bApkIG
Received: from pps.filterd (m0150242.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NfCs33652799;
	Thu, 10 Dec 2026 00:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=7cXN3tHF+07SoOtY01ZiNDmky8jZ6FjyutkpEihTs0k=; b=diYm1ENkyrl9
	5zsJBUfka6xXYGrGZQM11CugSolI2lbONSrgl0ZHGBRqD/JZ7LcesCcJY/5hfjwW
	BnT8uRgfBYRAODpoBFKlxcpxYsLG/nLd86C9clkrd/yj+U0MuEkRvNGcC73HYnzH
	JdlUraxxqtvfN5K/CMMd4DDQe6QL3Pg5sU/DJ8TMFur8AuvZeIqzDdwoWey6E+tl
	/mdwVO4VsndPDCewRj2t7+zIoyA+Kx9a/7yC+qJbRr9ajevcVEY1tIZggI/ZFOFC
	4NiIKQS7KkxI6l9s0LuBwQhvRiBn0O7TIxwdPpiY6/z9mzBQVsjDPdiOeEcNOY4U
	3bht62ODRQ==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012057.outbound.protection.outlook.com [40.107.209.57])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jfbhc58w9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 00:41:51 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vnkL8veeom5Y6nujPEWUB4HmzFDfs6XA33dqPt/7XZakizWOdk43M3c+wlXEHDjQRyjdpoU8cdHrQ8j5WCoe60Ea35bsKV9+7J9AhPJsge4uji157O7k75M6Xq/x6DSSruvtuLz0mdoNAanDmFbrjAOIPdvgKrN+JgiUBJR0r5SkJWuBhUtrqXZ8Byu0D1rJNKRcY5bzpikqEP2kxxJRKLQ+Ib3ewqPWdNwO3b7ClFtPSdvw8rhNgoUn5Dpwtgu0StBR20NVBe3Xkp854Tc1IAbsMzRm4CAB7mghtrhvOLMyDnog7HUXUR86kpHt4AS8k8+ZHJkRXpGIQNmRGD2S9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=7cXN3tHF+07SoOtY01ZiNDmky8jZ6FjyutkpEihTs0k=;
 b=i9/gqdEUYXjs4DHh5RBmmWBcpHSijt6maToay1ay3sq85EKbRXkg1KrAi6K8BzMkEcioxDWSrNxkpVDAlgsFnq7JJxrpkNAx/ZiQJ8YFTPY20IZDxq5RERBU1oAup53yrKokUBrJs79SDO5krX5nKZRBG8mZjPn9wtt1LiLqxrnni/rKVad3O4OIxgjNEd/BW4DW8BEinwNGDbiiDuOq5+TZQA7WOhuxkFh5GJwuQbQDDj6ILvZ2gktsB1IIBo6D6lSX9rET8alMWGYUXHrxbK9wHOcird/jrfHxZXP9O8KM6jOiYhsJGps6Z5Ci8ZUHJXPZZ3+M+sb1qGmOSV4IBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7cXN3tHF+07SoOtY01ZiNDmky8jZ6FjyutkpEihTs0k=;
 b=p7bApkIGKf1NmoCDDGwuk5cpFUeMGMs0pEjaLloIHU4LkU/yECVzhDFkQgRk5VqQDX7IRJFjstwGG6hrY9N4tqzGmUDC3zlbV/wMXG9u3W43GHsy7YLq8kK/G6Wwhs47R8nj9PMjoM1O44r23C1PxjIaojLYD6T6NqVOB5oR7XhIcUdVtnbaTPuFq1oOyuIs0Rz3ZG+WZ1hi8uXQ/4HxBs6GKHuCthuEb0wXL5nXYXIUCS08w9Nj8JkLFHKTT04gpQc4jYxbrDi5XzDP61N9SPXyzKsn/TRnrxe/PvEO1CaXGFV7htobrXCLTzCE3pINN8JSUzTYloJlvT2S54lURA==
Received: from CH3P221CA0008.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::22)
 by SJ0PR05MB8183.namprd05.prod.outlook.com (2603:10b6:a03:399::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 00:41:45 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:610:1e7:cafe::10) by CH3P221CA0008.outlook.office365.com
 (2603:10b6:610:1e7::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 00:41:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 00:41:44 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 16:41:42 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 16:41:42 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Wed, 9 Dec 2026 16:41:41 -0800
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
Subject: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device
Date: Wed, 9 Dec 2026 16:41:34 -0800
Message-ID: <20261210004134.3463111-3-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261210004134.3463111-1-dghosh@juniper.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|SJ0PR05MB8183:EE_
X-MS-Office365-Filtering-Correlation-Id: fcc856a5-e876-44d7-6078-08df56565d9c
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|36860700016|1800799024|82310400026|261022105027099003|261026140227099003|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	K6Ggu/mwUi4QNZD3Ei75F9x0eC/pxWTrHDTaXsDlsCPys61c5yelSzKkVXMxvLmEoEccv2iRsWacpwST42KJxm2KfeBBRn6rpmdLPX4ufHrji2CU5hce0SU+6UTt1Avx8E3SQhXmDW+posz7ZCV7KwstxFVLZ4J7ot0SNCnYqy87q4BshLanE0pY6lQRGLukY6B7gyQukNo+o8nCXN+5ik6JCLHogr/fMmvIGF3pL70EusqBSmzolSuydm2phPWuHp+pid1zJ9sH5n2t6qMwkKhwWlMvkOHiFdljk0ejvuW121mqMCkaewpTeECPA949PEku/Ts78fjrdoBBb/8jcMB72JdgPS+fBmVlDnMm2Fnn1roHq7NFdly5b/PiRsQg3Q0CNdX+pSzQDJHeLp3Y/QjcmXocxVIasx2umVcq8jr5rij/czZnUJsgWlKiI7xUD16efq6GHGx45EpDy80B33I5WefSb52jlP+dkwZgRvhWotOpzkrePR9CPle5ICMm4fPprhpryRdMiheyFu607iTi8wLKu8Dibgo37mkaTfAIuU6mhHXrB8V4iZAjEu7svpyyJfNMyLXAr5uggT64UxC1swKo06RuJEtM2FtHLfzvRElEcURD8l/YNhJo2vQWPaXPjbK5ccspQJ1AR0Xm3AQC+PZR1Y9GGaZLxhaxqudd6fn6eWKloDNtiNRh5BjoL1RIwZ2c1ntPks8bVz4tmg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(261022105027099003)(261026140227099003)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W2+nX/wpDRhFbhUY9AVCtgh7/1g7BqtNMXGVdgxqA3ZhR9rmDA8NgLv/zFR+dlyD+m8LqVv3+tMtMxWQSe3ElRNRdoKwf0b2QjXPoxDAQrLb9how8DVCa90OgyrQFnuoKoRqCTLLreCGQB24HMxMUo46jow38w1IIGruENfyBCKvR+WoYBcvulmeZRqnfw4SxXLyJV7m/vu9DbCk59IYxkPjOpVgDfbuvg7FRTgzfSkLisJ7fKBeYIFzhcNxPiLeVwT7PgL0tE+t2wfkp4Oz2ZlwGPrtoMVN8H4LkA2EMiOnXw/lxVmV5DClBS+hCYrhhctNP5XM5wku0ortAfUVNGls0awnGR/mQcnA37s7EjR6DH1NJHQXP/L2JwrtsMEnWu2N+eTehWI2ed2jrfZrNuL3xldeJLLEI4KEttVKAJwVjYsfhO2fo/1jwRewxXmi
X-Exchange-RoutingPolicyChecked:
	VEKrxMYaJEfm64ziCqJqkpPEJMOIwzrXucgMJeJ2NR9XYYhV3MVnIUC8dH7Fj7AAaDxK6iw4rgRpXUmyCmvIjBB6eyiEHQyEz6uha9rc8GfqyYAQiMxSAubKJKpcr6gMbw9IHS1tbiFlLogwoXLwwnyH6h4+MHl7KfItiMkncPkFAOdctp6atP6l6Hp+/sQmLYqzzxQh2nbLY9L0UJ06BMze3JdLb0JJnh8a+rA/oqFqniU+wFRImfxKhIOroqPcK3f8tSrvSmATlnUA4UPI2IJWHQkHqDd4USaua8sHinwnJZqQZEVgce2+mTl57aT4fG/TelUp7s3jTHQ15Tu7TQ==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:41:44.6162
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fcc856a5-e876-44d7-6078-08df56565d9c
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR05MB8183
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: AvEwpHMjXOI95NidvQWhFrJvhrZAgrUO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfXyTM2YA40VR9X
 QkDMfDCaeeVlkU04MkebRiMhcDVBzdUB9h+WbsLyy7iTyw3oAr/pOnxHUrkbOLTvV4cRLR+J9DP
 9Xs87Kacv6C+O34eju/n5+5S8UbzWxS0AIQ9Jn+zN/jYdDMrK2189inn8LwcJ/bWr13vIOWJ4tw
 JIEe7SNJrCTgjDWRpXLkazn8x1TUXXszGFJIJAXBcseWFzOsBtn17UAy+IDt6bNIwRyMd0BMClr
 KyF8v7HbZbndzcMOpSO2PvaSk/9V/j2+VQU8HvCQTbUgKYNnRIk68W/KrecSALk7vuSwXrDoykN
 rci4P/DFICmXhBN8//QACp5RHQ+xFipzXt5FoTkvz8rVKR6DfyG78oRobKWKSEloRWGVyMnFmww
 Jsdrgm6zK4u3pfn+D+2PVdUZefaAn1iTo03sJ/gnyygzinNp2FoSGhmnVDCTK84W6pH8GUTWn24
 Ot6D0snRNs8RgRCxQYw==
X-Authority-Analysis: v=2.4 cv=CZCdd7rl c=1 sm=1 tr=0 ts=6b19f550 cx=c_pps
 a=Ovo9riOs5JmVBBfNyWc1Cw==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=J0OTuHAx6l5K1fCpvPfz:22 a=MvuuwTCpAAAA:8 a=MTp5rKlkrcmFNEt5L7wA:9
X-Proofpoint-ORIG-GUID: ElRmYqTwWRedc6dXp6hwOdjftzIVKy9Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfX/fMNEKZfJKU+
 wjPZViSu8dQ10DgSeVmyMQVnGj5DEA/jw5LvEgd3IIipWhgSnSkWJjQimbwOcQFaFideCGzEAWO
 RMmMfxVo4eUmI1my7hZjhCxVobnIUPc=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 bulkscore=0
 malwarescore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100001

From: Debjit Ghosh <debjit.ghosh@hpe.com>

MPS MPQ8645 is a fully integrated, high-frequency, synchronous buck
converter and offers a very compact solution that achieves up to 30A of
output current per phase. The 'P' variant is PMBus (1.3) complaint.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v2:
- no change

 Documentation/hwmon/mpq8785.rst | 7 +++++++
 drivers/hwmon/pmbus/Kconfig     | 5 +++--
 drivers/hwmon/pmbus/mpq8785.c   | 6 +++++-
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/mpq8785.rst b/Documentation/hwmon/mpq8785.rst
index 198d5dfd7c30..cab1c005d578 100644
--- a/Documentation/hwmon/mpq8785.rst
+++ b/Documentation/hwmon/mpq8785.rst
@@ -7,6 +7,7 @@ Supported chips:
 
   * MPS MPM3695 family
   * MPS MPM82504
+  * MPS MPQ8645P
   * MPS MPQ8785
 
     Prefix: 'mpq8785'
@@ -32,6 +33,12 @@ The device can also operate in parallel with the MPM3695-100 and additional
 MPM82504 devices to provide a higher output current. The MPM82504 operates
 at high efficiency across a wide load range.
 
+The MPQ8645P is a fully integrated, PMBus-compatible, high-frequency, synchronous
+buck converter. The MPQ8645P offers a very compact solution that achieves up to
+30A of output current per phase, with excellent load and line regulation over a
+wide input supply range. The MPQ8645P operates at high efficiency over a wide
+output current load range.
+
 The MPQ8785 is a fully integrated, PMBus-compatible, high-frequency, synchronous
 buck converter. The MPQ8785 offers a very compact solution that achieves up to
 40A output current per phase, with excellent load and line regulation over a
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index 0f160593a1b3..206afdc24cf2 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -651,10 +651,11 @@ config SENSORS_MPQ82D00
 	  be called mpq82d00.
 
 config SENSORS_MPQ8785
-	tristate "MPS MPQ8785"
+	tristate "MPS MPQ8785 and compatibles"
 	help
 	  If you say yes here you get hardware monitoring functionality support
-	  for power management IC MPS MPQ8785.
+	  for power management IC MPS MPM3695, MPM3695-25, MPM82504, MPQ8645P
+	  and MPQ8785.
 
 	  This driver can also be built as a module. If so, the module will
 	  be called mpq8785.
diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index bbde55028290..6fdeb1d1be60 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -12,12 +12,13 @@
 
 #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
 
-enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
+enum chips { mpm3695, mpm3695_25, mpm82504, mpq8645p, mpq8785 };
 
 static u16 voltage_scale_loop_max_val[] = {
 	[mpm3695] = GENMASK(9, 0),
 	[mpm3695_25] = GENMASK(11, 0),
 	[mpm82504] = GENMASK(9, 0),
+	[mpq8645p] = GENMASK(9, 0),
 	[mpq8785] = GENMASK(10, 0),
 };
 
@@ -113,6 +114,7 @@ static const struct i2c_device_id mpq8785_id[] = {
 	{ .name = "mpm3695", .driver_data = mpm3695 },
 	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
 	{ .name = "mpm82504", .driver_data = mpm82504 },
+	{ .name = "mpq8645p", .driver_data = mpq8645p },
 	{ .name = "mpq8785", .driver_data = mpq8785 },
 	{ }
 };
@@ -122,6 +124,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
 	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
 	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
 	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
+	{ .compatible = "mps,mpq8645p", .data = (void *)mpq8645p },
 	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
 	{}
 };
@@ -148,6 +151,7 @@ static int mpq8785_probe(struct i2c_client *client)
 	case mpm3695:
 	case mpm3695_25:
 	case mpm82504:
+	case mpq8645p:
 		info->format[PSC_VOLTAGE_OUT] = direct;
 		info->m[PSC_VOLTAGE_OUT] = 8;
 		info->b[PSC_VOLTAGE_OUT] = 0;
-- 
2.25.1

