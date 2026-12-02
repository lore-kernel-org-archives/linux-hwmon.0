Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174901;
	b=tcqG2J4bGZH6VD0RPr+ZjdnM53zTK4P0DKLzNRWKYKXRFYCoJWixNyt+eT5ycsEuGkYf
	 E3I9SALiz9jh552c6e2uw83BZeRzQ0ZUqNXgZq6WLko2YewyJ5XLGaCBS9fPT9z9FdrlM
	 aJXYujXUk7IrzmUGqhn10jdfRmetRCUbu4yah3cHaODcanu+OvydKuQdiklLBdDjXnUD3
	 x2fB4d3Sdw0wdBlfMlgmCBqZfmav8vqrBFp2Q/P/apNaInNP2vPRrAYJvmCuf49q5NLmz
	 cQwy07o5Yt3976kNi3izc9Iu8/6Cl0Tum3+5Y2IUGaQWvfzrSc9K8ReA5pOClgamgGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174901;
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=bp93GKuwFR+58jWlwRim4xaMTEThfIi5j0oW8+EkpUM=;
	b=RAYXnSLCSGsEH0tC36bGgjSnDEmB3vYNjECRNHwWL1SjhylyWy0OQzaQ/LwBWWajGOUq
	 3QbiIFXcF3ZMdF9AQ3hnVacfJrBvC3E+/LWOHvsA7EuJaRa44ZbDn5CEdWyYM+ZM/c+6C
	 v74KcAJv6sDILPHrncRfh0B9tYczIbynSr4RKC3QMrNKtisUKf+ax8Azv0aNEhDYGkUwm
	 gZf3NDiLDHfN7I3uVdi45zxQP3PCW4WgxGRVPp9snC87tLH5q1jS8CKuHCLb4weD9Teh2
	 9rn/kYNNDpRjdSuZCcqj3lkOgBtqB+qAXUoHC5S2UpzqFLowrku2Lkqgf3uLdEjdKCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b="0ds/LozE";
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=IAZwFeLY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E51606A336;
	Wed,  2 Dec 2026 01:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E51606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=0ds/LozE;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=IAZwFeLY
Received: from pps.filterd (m0134423.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2028NW877832;
	Wed, 2 Dec 2026 01:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=bp93GKuwFR+58jWlwR
	im4xaMTEThfIi5j0oW8+EkpUM=; b=0ds/LozEld/nvFd8U3CGHFaXSlAqcqZxpf
	zB4lO3R4NqH2fj04Ft2w0t6DDovQsl1GdFzvPTWqTgKUVWot8KXAJBGoflUZSYw7
	TT5CZfPugG16xtBjeGrKqksg5mTNrKUN6C8kHchSAL43N7T28Jla5bgYErt8rxZ1
	3DtMblpP/YQlB3ob1E7OWXE2EH53yHnWFq8e8x1Es/HDGRBlDTdjGjsAOq5cxz4L
	+DwmdxnEuwcdRKqc3LYK4fZHz9q1ZT6fVbAGY9ETc2/64HPcKWTb4oTdPbfXUBAj
	9Ti+e0YE91d1lHlEKYPbkwtfH8XsS9ffMNl9AUbApeBlrrk01T1w==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012030.outbound.protection.outlook.com [52.101.53.30])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja4m4bxtm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 01:27:51 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NrW6q/y/2pUt1vDZ9QRWJTcBVRnXZcqjqJjR5Oed406XcXPb5nREeNo9OOibKuyTHs5e02Qcn8JjphFPVQQdgbDSVpf0UOzmn6w9xi/1pjwoGS1ZGXUttec7+BmTmqWkq0APyo2dtfToXpK9tGrvHC2uzW/ko6asfmW1PWGwJROx8whb2XPu0RZ9OA7PQ4fhLaFN4sJTBC6O2DDv16kp+YBbf74cDDlWdkfn31Xm8c6sxOb+XeCe3U7i+O61pAdqfpGpFceivA15o1dNFZGj/v7tgPwH+LvNsiIT9IbQU5XgAbsFmsHCoEXI3p30JZsgwHQ30OHzp36woc04JB6TJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=bp93GKuwFR+58jWlwRim4xaMTEThfIi5j0oW8+EkpUM=;
 b=c4A1wvr1kRZPJ5Md42NKik5+aipqxKp5I1MfA4yIneyBZa5E1kpratOWye2Q4dF2eKK7QMrfagNLGL+TnZVcDinrL8LT8xgXM2MoUzM5Ll1yO9C7MrZcwyVxcVShrmtBz9l+Sb09NMozboMMsN6ePpwAszqy2zdgIh9qiwP7jk8gkMKNMTRSHh/MLtkzbC+MId9VE1gjFgQLbe1XS13RaMRKeHCcAKqXly28AaT5N10vlcD2ctDvpdDympSGxptbTACIomyGpSmF3LMkBF5MaBMIpGQcD9XPK3oeYH/MbReKxY4cy+qMRV0O2o24jQ7R09Rj9RNMOpk0YnGPJGyQhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bp93GKuwFR+58jWlwRim4xaMTEThfIi5j0oW8+EkpUM=;
 b=IAZwFeLY+qphTBvzzqjKDEQdKYhvvjeMxvr5ki0uZq94ha5pWgao8j3sutigUOPYXbLiAOZHMAE14Wsku5V+oH4W3E0bl3dNDxqOhscXU3irS4bRVR0XWEWiN2fXtGcXHwt+TfAJgL9C5njh5K0ZiZXqR7NgM6qGRhAmcCYD0hy4WEj6aqHhNIbB6lBn52Tq9sFgtYHHB+husUrR4dC1cSwlrdTJMxOdU0P8vc8ApiJ/vit6ufH/DDUG7S7UJjyPldbw3tEWhaJsSKu3YE13Qturor3LwR50Sg/dodYLNAPwWXbUbdtHD81/AyKmIjxD+zjMbenSWPfhb5N9GZ38SQ==
Received: from CY8PR10CA0046.namprd10.prod.outlook.com (2603:10b6:930:4b::24)
 by PH7PR05MB9712.namprd05.prod.outlook.com (2603:10b6:510:272::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:27:45 +0000
Received: from CY7PEPF000000EA.namprd04.prod.outlook.com
 (2603:10b6:930:4b:cafe::5f) by CY8PR10CA0046.outlook.office365.com
 (2603:10b6:930:4b::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 01:27:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CY7PEPF000000EA.mail.protection.outlook.com (10.167.247.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 01:27:45 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:45 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:44 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 17:27:44 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH v3 0/3] hwmon: Add support for pmbus max20754 device
Date: Tue, 1 Dec 2026 17:27:41 -0800
Message-ID: <20261202012744.2802478-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EA:EE_|PH7PR05MB9712:EE_
X-MS-Office365-Filtering-Correlation-Id: 64c9b7c8-9ec1-4537-b2c5-08df501377c1
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|18002099003|261009223027099003|13003099007|10067099003|56012099006|261021135927099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	4vwKKlIGkNCDN2eSOd477gXcCg5A5j5X4cyrVkosMQdFRZKWaVXIwXj/+gY/MisKExtlYAHel2YnrYZ9G45rj/aorTH+yERhN2trVMIvsbm0P0mIQNYBJFKVlqxrIqEq+ftG2pBEf1/B/yQZ7htpn1Lhr3ZjsYT3HaR8M2WuxFCMlSoteUAIYz5bl1pLCNZORmZu5UpC/9QGpeY+rhlQiaJ8t6ObGCHFT9Fj4FFSbCwwsh9DapMOt8hBvRp9QmJPCSY4t3kz2oVBC0U6KxosW03YjLglX385M/U1aaDvL5Lv2Qjxapdg4IwTtXlk/0Bl9OnmbWtEBh3MTHXYPgijv2qphn5kpgkulLDA4lKuY2DMevrG7ITLv9Ebc6s6vM0/Z6253teSpR/0kYypV2a8+W4hg+QrcT9z++SZfW94u/xJW0C1qUv/doXMsU1R1VWu7l7WZZvg+ZPQnOsb6/CMDt6M8648ZUmFrpkeBsKzg1mBuqRBSdq5Lw3MfyK9o3+d4kMVXpSbZ8AwGffvjkiaQ0zefbPYWMibscshCMrHLI9zsiguKGs2FQyV26/cLFaXOlcl+JhbOuisupEOkfMXs4t0QRRjyOqzYlXu+D/ZmnIAnVd98U48mfpTcKL/unmRzjHEvvTne6LY9lQcIsql1ug55ucFi1REqebvzMPe7mo=
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(13003099007)(10067099003)(56012099006)(261021135927099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WTbmfteZDJzkK9v9jdNjGs+HBWElJ7gqIulkT94k2lqQ5TAauMYmqPlpvEasFmH+dg4jVRaEPeyxxMNXWQahDT94HQUNlrVKyaC+L5sxHdLcF9p9s7/JfyJwxMWuG8th0axwmjDLKg18HesEm2HK2O/NqU/dsOuSNbrp4moLCpGiwEK/lIxoDU51JG1fMm9i+CxI/EwXzVECy4uatjr8j87xvq9myhyxmb+OhZa8xjN+YkAvHYbyUeXZE6iguFZydO+yAYu6sHJcZPkV6iA2tVI1c8nzyv8FwvtVzQOfVjX1WY2LGOKZ8GqcbELVPWPUQYWMkTrhIasDK8QhfrNy1+hFU+IBzv2/2lo/qno8PmM3QVpHwFQcItBir7qLwshpGIuDK+LX0sX52EyjHE1lN0PUVSIPM1VNsNDejwM9iXaSq2RG8Ib/O/BG6d5WSkIA
X-Exchange-RoutingPolicyChecked:
	EXsGh7fze4UJ0m61GgGK5c6TyhH9E2NtuAPRIN08l3jd/RAy4RreMRSarTXjWtB1IDFSDSdTKwbtxF2BMsNHV3Jss6Cfy65awct5krietB/jKpZngFBL/StF6CtybX2EkOpw3sL+tonQSW4vGbX8db+l4yM4jPLE81k0lOS/Iu/gsbcRMbZ7Cm+3mhev4dUst4O1GaX2kqgp2pDHtxIwYQx/CsiGVNJ2iADfZMcRkll2OFwDWcLQo2BIsMd/nVFlxe882Ap9uM94eWA7jHyQqt5bvF+nuu4C7cRUH4GB2pq2w/a/qEKqT99m9Ob7V5ON+oywHlRrfgZBRGgdwxcH1Q==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:27:45.3086
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64c9b7c8-9ec1-4537-b2c5-08df501377c1
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000EA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9712
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX3PHUgxyoN2sw
 suwrSKxSvmrmZcsGDpjTxkQaC/4/rJdAxKHOkapfeBLXaDFCJ6HEXWW9v6tBII2S4NHbmj/yYNy
 y7bUx+2c3wsO9BA0ztkrE8U4Ol2rRJv+sg358UUZl+Nl1pqbl4eI39162fRZ2rQj+6UPa6hRPC5
 bNijE2NyyMsHShIA1NzaNhNR7IiCbdN1Hpau7MQYT9D7ttxgKb6iSei7mLpg8QB+MzpYduxYOly
 PRgBpuRDOhvvj+6Drxswr5307I1kVKX2pIfw05IXxNYG78ap381i+9Gb7yg+p4vU0/+Yw/boD06
 E3zBtB1rGoS2a0M0e7liqr7/8ibuLz35XjHpn+Z+rrNnW8A8lyzq9A1KDOw7jXgkD99AurERFyc
 4savjlkJlIqZf1+7dkyQY4F4Nchp2FkXp47niPdAiqkGWMwU/7RWotR6GD1G27GEDIfsDUaTpAz
 984yLJEPizrH7wAoBDQ==
X-Authority-Analysis: v=2.4 cv=PKaaavqC c=1 sm=1 tr=0 ts=6b0f7418 cx=c_pps
 a=bYEXqv4PBJnnT5HxTb2zpg==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=g3u0LPWLDYfGfufhFw6-:22 a=gAnH3GRIAAAA:8 a=MvuuwTCpAAAA:8
 a=4YXAYIA0_OQYsW_Z0B8A:9
X-Proofpoint-GUID: TVyXf3VjG8eAVm40pzs7jdHwV-ACn9vG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX6nrhoDAR2INk
 H52F0nGyvHvRnOq1LV7sKCfY92XsNPg29COXi11MSaM7JgDUOxWYogP+QWFKT3NHzyURLAxTvIn
 cK2lMzQVbgiqFcQkTEKltzBuTNFPooM=
X-Proofpoint-ORIG-GUID: 3MDftNxjcnsLo4dq_sTol3a_fzk87R9k
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 clxscore=1015
 priorityscore=1501 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020005

From: Debjit Ghosh <debjit.ghosh@hpe.com>

This series add support for max20754 device. max20754 is very similar to
existing max20751 with few differences (details in the code). The
datasheet can be found here:

https://www.analog.com/media/en/technical-documentation/data-sheets/MAX20754.pdf

Changes in v3:
- drop max20754 Documentation/hwmon/index.rst in patch 1/3 as it would
  prompt a warning when doing 'make htmldocs'
- no changes to patch 2/3
- no changes to patch 3/3

Changes in v2:
- add documenting the max20754 in the Kconfig help text to patch 1/3
- add documentation of sysfs entries specific to max20754 in
  Documentation/hwmon/max20751.rst to patch 1/3
- no changes to patch 2/3
- changed subject to reflect trivial-devices instead of hwmon in
  patch 3/3.


Debjit Ghosh (2):
  hwmon: (max20751): Add OF device ID table
  dt-bindings: trivial-devices: add maxim,max20754 compatible

Georgi Vlaev (1):
  hwmon: (max20751): Add support for MAX20754

 .../devicetree/bindings/trivial-devices.yaml  |  2 +
 Documentation/hwmon/max20751.rst              | 24 +++++++-
 drivers/hwmon/pmbus/Kconfig                   |  2 +-
 drivers/hwmon/pmbus/max20751.c                | 59 ++++++++++++++-----
 4 files changed, 70 insertions(+), 17 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.25.4

