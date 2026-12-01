Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169131;
	b=di2U65TIVVgMUVy6XixC4Hu0bXZjPNe3+nlDG7DXNBlGZ3r9cU5fu1eGZMIK35BIf5YE
	 rHhfELD3aY4C3umKfeedS7TygR53MTCbQOWBHLOw8xDKgL8/VJgPgGd6otMhRjUZdA0wi
	 9VUcDxV1y+nGJqFbTv8060pJWysrdBk0IoH3Zfwyk9btKxThSL5Q6XXGdsRdoZG6qC5x6
	 TmtMCD5j7JjwLwvfmX0IMwaSjAN80uwtaa8PN7L2MgPLT6ai/9vNgnGLE9TfMjltr9Zt0
	 Nolxol9o/PmTCbPb30m34rU8VA4Y2xERzCYzfCPOnINZxph+GjfxEAEYKUaYwkChWKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169131;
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
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=QDhd0YB7AlxO0AuTiAXm98bF2OeyYGxlczqaMVnHiwA=;
	b=V7IUb4bIHQ2DFr9dyxGTVzzvKs9EC1BTcaVcJ5AGurO9z5LrG0T9y1zDLsg7zQymgzO+
	 +I+FvYbUgcjf+rpugDpqqDSu8KZ/6SydWD5IU0YyH8kktySmuJkywjPZcTilFYmcRJzG4
	 I97/sIx8NY2/W9Cw6x1+Ux93CLhBnWYOJTHX17pCFL7XiNd6ZyQO9yxtVZ6cJrfnzK8Yv
	 f/2nR9VX1c6SGVU5+H5j9T+IpfzYTHK3tQT7vsPR0fcraU8dd19ZLLKPb4k2BSck80NWB
	 3Vu0M1z4uN5RIRWXS7PBYh5qB6usAxuHC1gM5H6RKMz5EassR/atNnbp+QjlEP4ahaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=D0R+Qpts;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=q2V56j4N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316CB60A5BC3;
	Tue,  1 Dec 2026 23:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316CB60A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=D0R+Qpts;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=q2V56j4N
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NVnFl325067;
	Tue, 1 Dec 2026 23:51:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=QDhd0YB7AlxO0AuTiAXm98bF2OeyYGxlczqaMVnHiwA=; b=D0R+QptsbWMO
	L/GVm0+8OiXRUwNt4TKTRdWQpfApR7MU7yCN5/RSUPR4SL1pRZSJBuz7/DbJHPNR
	g2gHGrzNMhS0g/+DOuX17tYTgQPZNu/yMH2ANfh6xkmcfxNmmJkG+3+X9IT7IuQS
	C0XEhs6BIMZePWhxYsGZMMUmGrAW+6rUo5Lz+KlTzMBsntIF5mUwizADN+YEAuia
	rJgLlc9IUY2mOSRYWIcWMj2623glQByh4I7Ewrtx14Js623hcwu7R4+1XSsvHGNv
	+zcKcGE3IHGaASloNrpkyVBRInEt3uIZoSkEWVgsrhulx7fuu6bxI8IsrrhbcIrc
	lXddvU2ilA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013019.outbound.protection.outlook.com [40.93.201.19])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja2r0cdjg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 23:51:38 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gExCP37aIbhnf2bjdKTxUpT8EUO298fnsNCC3AzuZQN2eAruqNS4cRb/ZXLnCpTq17P+S9BOEwsu7u/YH4TNN0i44NCcb7NG/dsKEPH3tSB/EUt1gR7d6kWm9aNq42mX/5uCfCoiho/a7tLeR9HtbZIFARAM+mclktNx9JbP+Y8UR9dlP3c04jKdUxf6bgPTMDvCCd5tkLNifFfCF/S9ouUTbHmAAJ1PP3nN11QWpdNjD6dvY4+gXkYyoPodDtZZDcuE5aGq1a7eP8JWFZwj08AMH4BnmaNuUePIQNjqwnJvigk4qmQTn62BlbtU5tw5MX2xJg9g+nTWeVzoV88/sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=QDhd0YB7AlxO0AuTiAXm98bF2OeyYGxlczqaMVnHiwA=;
 b=ylG0xOOmmLXDfWWBEUjYqqxTr9I/GngAtHjkL3yyVj2hbwt3rh5GSwr6P81YTCPTEFeDYF8WHvRdO9+Ct6ZMlgP/zlc1NU8x+Hp9GiykO3HfkoeO03jkHnponISCDi1tAVrRvY4SB8wfF6hIB3CesHasfboqpXW/QAgLaj4Oim6Y6W5EOV0Oc01D1DU+uS+Kb/Y6o9iY/SULplbTE7s+JAyRV6RI53ggqvzb2uW7vL1IYMzDH9o3k4zniKWH9SFj5nGZYPeqfpCH2NeYci98GH1f94odqAO/3TX0rlMZyjSRcTgVJ64v4bTG9/OgPI/I1FOBZxa/3yR4ftetz7kE2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QDhd0YB7AlxO0AuTiAXm98bF2OeyYGxlczqaMVnHiwA=;
 b=q2V56j4N+HXbjEMz0GEat34PBNIb5TioSleMYxb2yfO0zbUJ+bC5qprDjDAR/0TPthvQAVTldwMBPgoFsHi6Hy2eNl8H9q7kebqN92iJelPscyQ9pGaZY+Ope6VU+4uLXX36EWrQv65fNezwkbliH90n/IKiaGeJrereDVbBMUrz/DVrGCUx96OdDSyQfGKR4DV4znegD2fUGxFxOedzpHV4ZhyI5m4/CUVfWyrIkcMURR1qTIbv3Cd0h3BN6Txi818Z4yoKlpYjyT4NNGvZ7dE/xBqkPwuPksA3N2+khex1z2gYVKL1yh68UFPkA0xLPe8O8/qLt1ROFCaN99+F5w==
Received: from CH5P221CA0009.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::14)
 by DS7PR05MB11063.namprd05.prod.outlook.com (2603:10b6:8:258::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:35 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::a9) by CH5P221CA0009.outlook.office365.com
 (2603:10b6:610:1f2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 23:51:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 23:51:35 +0000
Received: from p-exchfe-eqx-03.jnpr.net (10.104.9.50) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 15:51:30 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 15:51:30 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 15:51:29 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH v2 2/3] hwmon: (max20751): Add OF device ID table
Date: Tue, 1 Dec 2026 15:51:27 -0800
Message-ID: <20261201235128.2800551-3-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261201235128.2800551-1-dghosh@juniper.net>
References: <20261201235128.2800551-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DS7PR05MB11063:EE_
X-MS-Office365-Filtering-Correlation-Id: db31fad0-6b23-4386-9f9a-08df5006087f
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|7416014|30052699003|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	YnDTUPcF4aFqgcD0mgqr3pA+Ky8EQQ67RAeNpixqm0UyTUJ9i3sEBJwFNkn0peZPrH+Im0VP3h+j8n5o3FMCqSEu2CeETFn7WbJ309zFxe74Vs32H0meASKB5Ddjx5Qao5BAgA9jGI1GEaRrsr77GsFDCafLqyFaAldhdJ3KN30eHSwgDwzweM5VSu1Uaub3khy6EiOA6e+9TkjN1ESqeih76OfsuWUnnDCVjshP1cFE+vCxZVQBahOGajHshywBtkrHZAnG7jk5Fp9lLztcQqK4Ozy+ptGsTHt4ePHUTo3LtX8DB8N8kYK6dKdWhn6qqYy+9Fi+58Wj2z9/Sch5ITSh//XJ/0lh5Itmb53EtRSSKfOguxCAa2Tq7S46KU9qd1so0B1Q+Cr5v3RsTu6Rte9S2K7aezjG6v7HKlcgYqWBh8acu5kmfA0dUp2hL8+4Ex4RNUWSVxPHI/BGZDnjOFrFekMBh9kLReihAzlQajlUthCCGvhZzpGYWQnAs2sHSZZMQGUNVNIFRij2lkvp956Tm+oCX32nfYfsmy8NB/1pLR/CDcE2700z2iWODaTRx+1xxzKUdWpyZwVDO21mJWdDEqUhq8TJJmCqfxLPFLTvGdXygjtdZEm8jJOrcu5JYJQjpm1tlqhPzzciEfCZpcTl4H5MUGY5590WXvUhiLG1DKiVJr0J+QE7sLqzeqQsP40tVqUXLK7aiK0Qib/E8w==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(7416014)(30052699003)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	buIH0vIcK6/Ra6c6JDMiEPX3TAIQH8KJ2W5AFGXK+9+vfnoGH42y+XsrU/MEi84feSkdteqVZKAyJjAS519AotcxGMzunMEJo/sLS3qZWNKMPtbacHCqWgoys16+GLbbQgTW4MXzD3QlJb/pR6hvh6qBcPnlt8yIaXEJckRZYQktrlruzGfXBBbf4rsZ+BfCQFgu5SJzyogCF29AcXcF4eu0+ucpYBF0GrqsQRt1/Kzzw1WIECyrcHz6nEvAHex+vO4m6EXyuNA8uGWqlrfplQf+SU6VmMRxtnorXwbB/+ARh03kigX7P6bw8sN9h+ET/POrFReO7k/imYAiFTLFEaUetMY4aS/V0py/3P56usTeRiWn4qsIYAc1CHErt7y819z03ESAoJoPi/IFkmL/O86uA5VS4zEFVwLfOE2yWdaUM0tt3cTGnYAjsmMGeDjX
X-Exchange-RoutingPolicyChecked:
	lsh8eIGgEGBTr2FvIFnegGtPrztXX8F1mRRYEck3YFeBMDzleHq0sCbq965ya5BlmHl4Zkh0l4QPk/L4UxOuRy2vaeToORb5g8WZG8d8tGZ9sJqwp3+YbGEapSsATHS2I/tYY64JQxboOzPFyHoLazJnMO+9zKnn9HwTo8qT1807CZO0kYh3I6dRWF/xCPUOiw6fwI/AlyLb1X0NtSVg1lcBJuut+mVtAwlKqpOLGqZJCfOK1oRpcL7KaWvxs8KmAFJwPq/G8YqnaZUioxYBaW7f0B5mIFBhDcVsakT/PQD6q7l1X2bqj5kbj/ImagiRcZApwMbTSEc9efALPBTx4Q==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 23:51:35.1186
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: db31fad0-6b23-4386-9f9a-08df5006087f
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR05MB11063
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=HorjiETS c=1 sm=1 tr=0 ts=6b0f5d8a cx=c_pps
 a=DoKDTACKjh9G6IJ+hAMtGg==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ModqzXLkJJ0tFyq98apW:22 a=MvuuwTCpAAAA:8 a=AM2j61vBm46bfKdbB54A:9
X-Proofpoint-GUID: w_pANyMR3mszZTHbkje4PXjwnE9x2AUa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX811RjHQ7d4ht
 1zu5FrPc4XmWwHYlEZXPs32LOW5cih41i3Hz1nVLU5ngOEtmld1pY3O3s4kyph2rp/WjHu3jSD7
 4Y4iiPBc35JzDCS12Tg7Nm1wuI3m9wI=
X-Proofpoint-ORIG-GUID: Z9BD2YvoOZC2yYP-lj8WRgILkUdVpcRj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfXwqVY9z3JzDKU
 klpMOBQ9KRPgpTpoAdvVVIdRpvDbIJGKOwISl1T2bKfjjV13jBvKFuE+Sbaybgqs8m6s7+AMRLY
 /xTgZF8LrHxN8eBFG3Nr0tM+eMR/wuvR9Sw6MwyRLZCEyLR4jvnjFmirPGRZsqoRrxoY3FhrH3R
 YFrggF/9h8F0qoegX+dKRWIWLiNzJP/nDxws51OBTwWsMhSOiHjYCqWXOhcyOoUohusGyM9F1be
 j3eSFmmyR3nh9z4D9G6r/zIf2PR2+AYxpSm2cwIqW0Ux8YmnfSkt5OVpbNBJIETiOT3BC3uEHy3
 eITpkEkkFM7fSjkNegM6g06yr6rEiiY6NoynX8QOnpQwE6i1qypi+YUJiD8jYSmwbomWaQLVahy
 L9lW/YfknfYzpzNpkiXGZ5HzvUM0TMKz/VxMy3DXO2rCSthTs4xjC3wyFlKlWn/L/O0dPjWta41
 PZfcvcSHgr4LBzmrUvQ==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010095

From: Debjit Ghosh <debjit.ghosh@hpe.com>

Add OF device ID table and module alias information to instantiate
devices through device tree entries.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v2:
- no changes to this patch

 drivers/hwmon/pmbus/max20751.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hwmon/pmbus/max20751.c b/drivers/hwmon/pmbus/max20751.c
index 92103ca5b575..58785c858cc7 100644
--- a/drivers/hwmon/pmbus/max20751.c
+++ b/drivers/hwmon/pmbus/max20751.c
@@ -58,9 +58,18 @@ static const struct i2c_device_id max20751_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, max20751_id);
 
+static const struct of_device_id max20751_of_match[] = {
+	{ .compatible = "maxim,max20751", .data = (void *)max20751 },
+	{ .compatible = "maxim,max20754", .data = (void *)max20754 },
+	{ },
+};
+
+MODULE_DEVICE_TABLE(of, max20751_of_match);
+
 static struct i2c_driver max20751_driver = {
 	.driver = {
 		   .name = "max20751",
+		   .of_match_table = of_match_ptr(max20751_of_match),
 		   },
 	.probe = max20751_probe,
 	.id_table = max20751_id,
-- 
2.25.4

