Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169131;
	b=cABdu/tHrtRJmzvu3TIjHb3zpRO/sKvteWKzJAasFZleNFQ/pqgZb+F5JsmaiospynsD
	 dWb63fBjDwjE16M+Eg500YC1PCu13yKPoew8ln5kvE3ydLf4vboyIO3tnoYk4oUtSi7wc
	 rNdnLe7q9njuldqOLavSkAz8TOuzvIwtJbLBnPaNIfjoDom5cnyMY9dpALPLuPWVOR67v
	 /t6L/7oCGRbW15iaGEUGiTw0b/GqMsES8nMR6j3uV7KsLNho3eUa5XuWX7dM27cEeQ3KZ
	 CppKI52+3ECPJmtmvbtC/bPsClkjTRALvu3RP4KWoHBYiNZKfRKmKvlp6RvxPAgMcCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169131;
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
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=XLeMwtiMLw631D1I8wgfCNgwYrAD+vB3ZLZOyUyXFLs=;
	b=O8PGvIu9naNgVI4krcsi5AjFvN4d98p2NtW3i20qa9eP08duae6ywipy3QHu018W6e/J
	 kDshIHQwUI7jPXmIjKNG5y+/5xb4Tx13s1jR3PNFJKwTpniCVocRZMJUomdR9oaLAaM9/
	 Ja+OVbiUOPd/WcwY0CRcGeiBknMzj6RBwFew9Gqs4SxUjakV/UtBGc6SiQnktNR/4mZ7a
	 GgIqB3ihY884+a9cm4/rmD99+uAThA04GAXINvzEi9KCoXDXDwG9PR14Mv860i1Dg/Vq6
	 fShUzwXFhyV2PEpvD4f8kA1O4GzI9OIWXk+c2X2djncwRgDxchcFRT5HLEHt9jjIDfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=XsO4r+1b;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=hZWfLi7o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2F560A380B;
	Tue,  1 Dec 2026 23:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2F560A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=XsO4r+1b;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=hZWfLi7o
Received: from pps.filterd (m0148664.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NTNkN1245448;
	Tue, 1 Dec 2026 23:51:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=XLeMwtiMLw631D1I8w
	gfCNgwYrAD+vB3ZLZOyUyXFLs=; b=XsO4r+1bxi01zQdLGzQVXq7ry28HF5Onlq
	WzKb7cXSLRbw9usdve6lGWXq7rupR0DJ52b0Q9zV2OAq8xnueKHZSy+56kq1sVmf
	Y2H0is/0Jg6fie4hl1GbpaHlfMSZcrIWLTTywo6izJ0DRqlg6mgcLczrVO3nLknh
	ptJgpHER6zQo/SoYO8/1sli0//CkuEdPrhR2IKE0U86VPheuFwSVcWgB4BgLrQwI
	Iu3XskOGuOO+xr/92Ry8JatN0YsedL5cOSFDNqZLDwWizYg8aNGGrKP9jwCPTjFe
	SgthmMliRFdSehBweuSwTO9PWW0Jnrc1b09qX9ixdJhmxKLlqUFw==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011059.outbound.protection.outlook.com [52.101.52.59])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja2d54y36-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 23:51:37 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uri+A5ty4Uk3f1FNx1YWqTFebwJn2IPbI7NYKUyMBmQn4oRzFwJi1dI8eZRgu/xgcHnMvpJrThmmN0nyv+3habGbDa6k4nSiA/bx/JW5OupGmFX0tWM7AwRelOk/MXzECSAE2r0eSqy4DCLkri+rTnZL1UH8f87Ey7u+X83by0B6XR9OsTQ7tcoXcQbFFITKIGYGULjqIWtV5hu8rc/DRYayyF3J8Xj19DoyeHXdC9WeX8kRq+aP5o9zL2B7Wr3Y0pK4YGP/J0QJN9JGcbonvVp/mWGCsvFTNcrxF5ag38fuPz3A52k2OjBkWe54hO0DfmN7Bxl2XiMOU4jdL3xO5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=XLeMwtiMLw631D1I8wgfCNgwYrAD+vB3ZLZOyUyXFLs=;
 b=HIlgZC6Q4Mwg2u/L/PDXuYmphGntr6HwEiCq+3GvdVjMvuHdTnSX3D38c3tD7MBXnh49STvt/Aqnyg1+LCGZmPQAoevqvGOpEIMM6hDeEctNgD9V4dTn9g47bzWHwOItAqOFztF1srUOJ4J/WR3dwShLD5RV4cmQrjrrCFhc9EsVtDg/kpf/kb2bHk8vV2LM8tBez5B+AW18PWrQe8Bzsb+I7KmsouvZRQqsuOMgFbSOa4jIRvprKKQd5Usmkwa8t/rkdV/2CDiOZ/UtJllpBWS5vdsSZ7vyEbicf1j0jXSbeeXu78pguNkdV+cRLTeKNuu3YR5OhZRmnj/iNRZiJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLeMwtiMLw631D1I8wgfCNgwYrAD+vB3ZLZOyUyXFLs=;
 b=hZWfLi7oxLqVR46nKrtYFqlhz+9a3HChrBlvHPOlJdXg0DyB57Of6jUWc7wii2Uv4uH52q4hIzz/hDF/bgBg56GFOkxFkp+yo9JyYj8gx8ZxqeG8i8fIBhuevnlOWEJ/c5d29vmt0m/cHr13BWbyARVk6S4AYEjb/+wezPXHrwQPj/UuSKt0AHyVo2oRb+Eez7bR0bDFmQNjvGnKRwXE7366KZkiRS6vM/uHa9ep6j9mp9S2xxlJf4aF9M1AlJGgM7MTtJRSCIoTyV+eVBgu4F458IcUO7hBWG3Cj7PHZRduFCRAHpG7ZPAv2JY8Kopl9sOGWG1cUJhK3f0ngkf67Q==
Received: from CH5P221CA0007.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::15)
 by IA3PR05MB11016.namprd05.prod.outlook.com (2603:10b6:208:50a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:30 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::a8) by CH5P221CA0007.outlook.office365.com
 (2603:10b6:610:1f2::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 23:51:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 23:51:30 +0000
Received: from p-exchfe-eqx-03.jnpr.net (10.104.9.50) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 15:51:29 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 15:51:29 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 15:51:28 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH v2 0/3] hwmon: Add support for pmbus max20754 device
Date: Tue, 1 Dec 2026 15:51:25 -0800
Message-ID: <20261201235128.2800551-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|IA3PR05MB11016:EE_
X-MS-Office365-Filtering-Correlation-Id: a9c20c9c-d9e5-49bf-dd06-08df50060588
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|18002099003|261009223027099003|13003099007|56012099006|10067099003|261021135927099003|261102123227099003|261021123027099003|261026121527099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	aCtb7Woi6bWElMc1qAoPcRRGIcCnPoNW917BkrRaTsRpeQENOrUREFsNeVfEHP6+xpe5qdamfGttYxKazaZCh66+H1uu5mbmKrB8sERV5M04NRDaVPffR2OjqkXv12BaLwEgYVhCbmd9Z0eBzfZN0mfNE29T/AKlE45aDfXigzOe3DgiwLYz+SbLEjgrg6ayS6MovzXptPmdHOWPEyvr6QB1+FTdV2qPBITZUzjWuET3h3vO1yof8kAZMvA1ZiYapSwiopNzhD+kqJln+74ckwGHTESvfU8aP/NOZ+4RRQKBS+Fcrel2OLsDiATj6KdSlJkWRApzfi3hzFjO2KIUP+qV9+XSJ34wlWZiP9ib1l5pxPzye3+Wui2ZPn6+W4K4jOXGaCkNlTXMejwVhAByrbrL2A2x9nomWYl3x29+1XCpDlettwBOHggEOaGZOvaklXvdzkjAeoAPozaP+4D19hzRCjTichO9A+p30/20foreOUgJJrW7P+R1P8p7YuBx+22Kxd8Cdl5zfdpcXGDMC4d1ftpeDUK1jn/QwJU/jPyrUIDQoxnDFaDUgI1taV+soJ8kgziCNGMTVXUr19XepTHbMIfRi4YWSlqjMUFK32x/Qgu9lav6VpscE/jCTpdS67oYw2DQ2UuEeD+ZiR2JZAk6LkZ/f1dae5qaT5lVHbs=
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(13003099007)(56012099006)(10067099003)(261021135927099003)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vtwVtyLoeejtHISbJ6i6+h/Dl9gG8cUri1vBoxAxd+GD+vAHiLa5UwiR4lhC3xz0XEWYqp+wolbMMYc9tUkce17CEfMaBVr1jqFhZP7zl3o6gKcVpr+5NpdSr3/mM6O8cFSp407rZq+ewcu5frrmgE4EychWHVKMkNvkgqFoRUFnQ0EuwfS4JghooTYE2M/xE7oGc2szxNCjUYSGGwSnxXnRJStq2bfnukXs/1I6/YubyfkB9ZuMKhHio37q99KkEX5G7k4avazi0jX8pIUSieVsmSw7EX/zS5c6eUNyaVzdyIXZNo600tNg9Tg9xfn3xkw5hglbVDUx9/HHw/KIqi3HtK3w8nSaLHZoCa1HA3WzkJcZitnjfgWvH1t3cWqvsOcvcfFf3MjU0fKOgyiBKFf7+PCQvWJNjvi3v5YNiQivlESmGEmdtRtb9cXJDvwC
X-Exchange-RoutingPolicyChecked:
	FBZViV3bzIvtvOAZhy6mO3E17K98GbWMAq8VTzJFaGEPUGUuqATyjdCXjQ8Px3Bv0L/XMiX9bOf3+02ceyRxGDwGitYY5Kf5EWxJrtBhh9dHWkp8qZEAtFq5N6ZLry6og1U08KLxNTEjdqPJNhtPua+eJMlw9Rvpp1i7L2fh7WBxBhbe5vJfAH/Ye8bZviu76IyN2fVfhLLZVlnITO6E2sU4gC55EY7T+aPjLsMsxPIk1VoRLAke/074c6xwfliBngXEmxlqBLW6yu9YCfKiJ1dLRecqYgKa4f9q5yOiK1LTGWqJ2p9EHWrRrIFbV4QYJVXV+0LUEjBfgMvvbe640Q==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 23:51:30.1463
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9c20c9c-d9e5-49bf-dd06-08df50060588
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR05MB11016
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: LP1XHDi37EAMIseLHwKuQ4GHQjGzM3u9
X-Authority-Analysis: v=2.4 cv=YdModARf c=1 sm=1 tr=0 ts=6b0f5d8a cx=c_pps
 a=MNM/txilNqeExyaWs+jKwg==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=NCWKwCw8Xy9Og0ibBRsL:22 a=gAnH3GRIAAAA:8 a=MvuuwTCpAAAA:8
 a=o0TS5EqYALFwZscUq1QA:9
X-Proofpoint-GUID: mWBUh9vS_nYCPwSem5o6H1PSVuBu2mTY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX4F8EwYF8LTjZ
 H9pLR6w5wrDDUQWAHV8GOEShilGWesCkessliboeyWSzdVErHXW6Ui3ZZnNld/d/PTQCGCHb3yw
 h83KroLcMGHd/HTvEH5LpRDYzd3UvLZtjqQAAkeln0YqX+X1ijnaY8EAR58CpOZXsaMgCnF1b79
 VIRvvThpWda3B7h+JGSig6Qsl4ga3tmS0ucloUA/j/TGXVn9360Pz7zDhWn5Y7xphZVf4Ys/m36
 v7+mfLP33gHhntJRhpTS0KTrgNVI3BqFpk1pqEMKh279Li6VqKsjvJcJU4/63Be1qAuFa9JnGfv
 kYc1pfiyiS18WUCrSctQcytEuRYyz9OSZoFvf5cmvmnCfLcDbEbMpGEF/NLea8H3ar/vEo43MWh
 RAo2KVhLBhIdloi7pQ44XdOaynjPfoYATuU1TxH1y6Cz0AE0iVG6R3+xAu3G+eBDonQpqxrhLNm
 giWaQz73PyxgXg04WAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX1XRCtjfRJQG/
 Ddcm19XbsNQ3TmlODbfKvySgOR0uJZrgC9mA09DsLLo4cHx+aFgx27MIVWGXlU5VajBvWCxJqN2
 NBMVdBGgzI7Oyh2YTR8zd7EWrlhxvuI=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 clxscore=1015 suspectscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010095

From: Debjit Ghosh <debjit.ghosh@hpe.com>

This series add support for max20754 device. max20754 is very similar to
existing max20751 with few differences (details in the code). The
datasheet can be found here:

https://www.analog.com/media/en/technical-documentation/data-sheets/MAX20754.pdf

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
 Documentation/hwmon/index.rst                 |  1 +
 Documentation/hwmon/max20751.rst              | 24 +++++++-
 drivers/hwmon/pmbus/Kconfig                   |  2 +-
 drivers/hwmon/pmbus/max20751.c                | 59 ++++++++++++++-----
 5 files changed, 71 insertions(+), 17 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.25.4

