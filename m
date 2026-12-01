Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169132;
	b=D6gs+a5Rov6/3bvwTpSvWgNlBZNvJmoF8QuZOUFyRnD1EEcsmM39Qltwte7hOi/hHWXe
	 T9ES44TqoZtqwlNFPhyE3epCuKuRCLeTETGhpCPrIMmkylAeP4KYBj8Dl70tsoifyFktC
	 au6T19Jxkzzne4CYIifC+x8p7qbu1QEy//4Qkc1MAcrV6ffKSFIIOOBm05mB/OX3z4mXD
	 O8knW5m9KdC3RNmSyGMMGbxdhuHMfWUJdA2kkKH+Pncy1UV2SOYVfVXhHOLR6NhVdrev0
	 2ax+TyKeohpLqADq4Riw4dNk2MiFjRzhP9rtiGvTM+77oszkqGbMoYQc3QdrTyy5rmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169132;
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
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=pV6rxBie4LFDF9iWCYBRPiFCEC/9m06xwbJ+EuGbGMs=;
	b=kOdiHzvNUQ/1hPaRrHhu727Bg1l7MnzTZO4ShhFBxcxpgA6GQj92Da/G8+AYwDeX7EMo
	 1zKmaN+AqN+b0RJ1aROZ3ngfSthiXpkca3p3e4N6E5CMZSeiEc3AqIZzlTHIMDTPB8WD1
	 ZIVPraApagQ1nW+qrdVudL1L92UefElttnb6huj5dg721uoxOvJSnm64u7+J8uEfXyOmd
	 Xm55kho4AGhX4cHzxGjt1hhz3ptfXFTsIyAlCvG79lGhh2odb5rxUsKy4axMtWxPpeflJ
	 v0wSmHQXBNNd2ZvZW/pI1itKWtHTwyRRKJKCiLnvXfTh3PiUE/A3jkXd8C/nfPv9sGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=zkL9TdsA;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=UCz3oSxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754DA60A5BCB;
	Tue,  1 Dec 2026 23:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754DA60A5BCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=zkL9TdsA;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=UCz3oSxP
Received: from pps.filterd (m0148664.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NTN2R1245464;
	Tue, 1 Dec 2026 23:51:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=pV6rxBie4LFDF9iWCYBRPiFCEC/9m06xwbJ+EuGbGMs=; b=zkL9TdsAgmcR
	pBWWfPpTifvrKEsv+LEL90UFUoDJe+uhWUniS5/Bqx4136nxau29PKhSrL1P/pKl
	8V+e0TzvD9qvaZZX5CZCn3qXd+aJFBw/ZUVeXh8TLmS+WAwZFBybsC1xSeZCScNR
	iY3j3+OsbwFT6YJ58HhnxDNuyJKGdJvGjL3TZ1VgwgR5iHX6exPVJdnI4zfrFAfi
	jPdTHJF7Bjd14Hwh6fwtY+7txqPCkvmhvrIV2MzAxnS/UgIJhar7ddS9nATvw57e
	pu9iMffNKawRAThN89bUAhiC9gh7tZjS/9EnTYm8yaKWSxH4fBbb7PFb5FmdAy6U
	W/D01WAW/A==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012030.outbound.protection.outlook.com [40.107.200.30])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja2d54y3f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 23:51:39 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rWr6LvxqWClApuft1z2hHg2imYyPZi+n6k5o1eVYK51euYwt4agXuchk34Hh9tGLNRvGeUtZ0FWEcfPeI/F2qivaPNBaCBongk1AtS6tGZuzROFWn+NlZr6NiPN/0rPRPCpnfWd9Z+6fFBUaGAOocSekHh92FYHblbbKLI+CgW7iN9tnoK1O3aXNjZr8NVhBsK9CGgE+xFGKkUrAovVIzc8UEeUHdQ18OV5RHpgLkAuQgkVsuVgMkpRFeNwCRUXrD6vACyznE/bbgM4+6AlRCGT5CGGRpJJg2YQ1Ds6jGrf/zHS0fSw8dtrM3IW4HzJw3VxdXqd0DoU8oKklXkP+gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=pV6rxBie4LFDF9iWCYBRPiFCEC/9m06xwbJ+EuGbGMs=;
 b=ZM2V4Q7cRp3D9qM71KSBCNYI4wcbEDDuRLhaFDmHfNGt4lT+uGoObYYJEDj1KPa0Y/gCFKxuMo8uDR4CDhPpLYlDJJKJ++MfXeXF7PVizk+YJfoQm4FNFL6pBVjgXOUOEKIF28qmplj1GHtlmX3nxv9/9aVOQ5+5TNlX4p/oRtw6STvEeqEjW9eDnFpnGZZ/jg/xl2GO3FHghe4bOXbpQm6k2hLMLVKNu44ebAY3MA4vNH7T4bOn4GkRE7NCXRKgFoMzL5DWAFnf9O3ozq7iGT3JsyuY8lwvjUKrHDBqXnkUf3IwJpIYUU9jZQ1WrJRoniv24WFJi4oZ+hG2Lno93Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV6rxBie4LFDF9iWCYBRPiFCEC/9m06xwbJ+EuGbGMs=;
 b=UCz3oSxP8E38LWmqSciMtK+PTNotndcP6GkTY6NUxPTmHsjOsIcwVrrdSs8dSC8wyg4AKht7CuUYvFQVEuw1nOju8zXjrZlhIsrFpwUHtTcgsZyKt+UCkSGqFcl6FufYZFkFilWwu8EUrCuZ+QLNZcKEmXmrq6Cm5lrkgmTzmoFAwta0BtXxNPlsgIo5B4pfQgf0LY42nZC5dZHJlqEdDsBn2/8d+Xg4RolltCqxDyIW44l/2+Fd+biOvsw5wWEkNRDSv8gEVw0PLD7ifH4Lqb+/mOHgAMVtgvJS1ZOKXzX0y5qomapn4FCRUXyy7D3OpwVxGANt7p/aySR5s5zjew==
Received: from CH5P221CA0015.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::9)
 by IA1PR05MB9241.namprd05.prod.outlook.com (2603:10b6:208:3a6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 23:51:36 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::5) by CH5P221CA0015.outlook.office365.com
 (2603:10b6:610:1f2::9) with Microsoft SMTP Server (version=TLS1_3,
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
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 15:51:30 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH v2 3/3] dt-bindings: trivial-devices: add maxim,max20754 compatible
Date: Tue, 1 Dec 2026 15:51:28 -0800
Message-ID: <20261201235128.2800551-4-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|IA1PR05MB9241:EE_
X-MS-Office365-Filtering-Correlation-Id: eff08a87-026b-4377-8010-08df500608d6
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|56012099006|10067099003|11063799006|261022075727099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IzW+9EcGWuNYSPZzFgrt124RR5dx2lBiy5YuFFNtGmBWyMg5AgFMl+yEVhWQRmYI7zNqoJExgTCcYrdqXDyqF1KdbaXiv5n7PPOBVZI83hETn3tTSrWRmqSl/QzJvyI8KaK/fhFxkkzo7cEEzHARrYW1q8HczLJXqRa89xZr4clZQ6q0pHjsOi0xYCZd4MxyxY6mMinaULXnpZx6wbV0EGc/5xXGI109a3v+vMC5Btbz3ImvlfXwymMPJFXocP2K+7CKIYU+/fZO8eH99J34HjHHWigmKum9dwk29U3NZ7qG7VpHS5xrapyTmdcgXUiCBbHdgysIhcfKz1mhrLOHdwHzPKTdSHBguqFtMf7KJ3p+T0yHMnz5JPLi/yFns8VktUNPwO3OrBdkTsjDcCLMCb2gc/1hyjMmVkoA7BOs2HapB9OswYSrrO88LdPqxvjWGDYLl6upB3MjS4aa7FGxAXXKpharOt270muttNfl3gj/It7COFB0wHSTVZUjg5aN/jR7xN3RfkjxfLFXbtEbyiXzxSz0Sq81oXXi106jCCT2sPCa1tghWsMEJXftlwYl6s5F8UNDercXTJ4lkY/JYF2xjyWHYxzsxvJYnOi44zA7jMk/id03vKmGIWlPUH4XYHTxSbaDZ6BvU/2yFl+CEkh7kS5VK6FJ8lQbWSNLVmmXrvQfiNfQL1n8Tu3gtzoUeX1jeVwE7GQ25TkHZsjZzg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(56012099006)(10067099003)(11063799006)(261022075727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nzVNUMYjus0dc2POX1qkhY0mou17vs+CECKMM4gOEzWyuXnIXcd4M5OrTjXykpFMEs6Dc8cR0ul34P20ZfgBXl3X2iqpvnga3lgS6rSRfFB63I9QUxyQ1l9l7kla/zHZY7h89kLhK+V0OVDV2UsGhR/Y8Y5xMh9Zf8nANtf1ClKtsjrM3OtiUydA5H4Yi+KWQWz0IbNOqkMhrfZ3Yrx06/1VNBor8NdC7xBon19n6vVK760b4F6G79G/IOy21t466jOzTFmQjpJ54SD3n/5+t4tkHEX/0enxbJHTyxBWntRfpPn0YMzcLbh6JRi2cdE3zq8V8vTtTEg4/sKdc3QrsrySGrKvLNIkBoAgZdYH03Lm86BTvZjFdiOyKewy0jZwgETzO9MAjrxXE2LbeG2OrloRSnvq0NTD6NrXRc0ePghrp98Oz6pj0tPpeGVNC7Rb
X-Exchange-RoutingPolicyChecked:
	fiGo9jKYtXZOg4mUUgDRyX0kYdyGOthnyuIiWvwmnYqkoKSDNQ2wzNKOvG+dPWfJBS8MAbMfHp4oL6PSufHOFyOr2UvEaHFCY2gPf66qWqSbvW09pt+H27wQ6MzUTd2OZbrRVIH9QmIo7WfYssGvVTARBcA+QqDtVFdEZuZe+L32XUkZbcAtsIWRpxThU4gOVciYS8JxMdq7zf09mjBfgI1bYyoVU6kkNPBlycayVcobK37XGGdjzHT+/8JY3lBjI6DDB0sS62Pzutx3OXq/nkenXfg3jC4x5CnPQW47duDasIzKyIIIbn/vFSMzhleXGRedwp2uJg5m5t7OkZY9pw==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 23:51:35.6886
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eff08a87-026b-4377-8010-08df500608d6
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR05MB9241
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: pPKwBy_8xu0tAH0d083TrnGq6pf_yEM-
X-Authority-Analysis: v=2.4 cv=YdModARf c=1 sm=1 tr=0 ts=6b0f5d8b cx=c_pps
 a=7AyV/nWbqbi5qqSn9KuTSQ==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=NCWKwCw8Xy9Og0ibBRsL:22 a=MvuuwTCpAAAA:8 a=CbD2gyqqR853AcFyMGIA:9
X-Proofpoint-GUID: y2cGh4kQ9oMJ2GnLfPOscUbwEKICMeZY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfXz1XhgreGHgGH
 gd1OKPihfLNT+cTLGnMktTJSzCUp78o++PHQ9lzdHpnDK2KCrFAmFz09JMnxfWSNybl/DXmDTcF
 fr+j2XLhi8Itogt6f0YBgYiKLWoB4e43J1IWzMMC60uXrFdjxgjOQAcoQq893nBQqQ+Uucj9HLr
 N3U1H7cV5OK/hWLohXDBtTiINbAM/LD9lhMCu3kQawqi6162/ZLx3SVMEgEfGTp8B6KvdQ0A+jh
 IVvpAbNkAJl+oXcb1eara/jIBIFhxXeHz7d3Y68INolh0JzDtFKe89SkJtC559c5cSkYeaoO6Dm
 PT+1AJb99hxQCWIjVAU2aaRYhpdEr9pRt6qYKeBOe7WsZVhK//9IfqEYCgi6vt6+5erFZXPomPb
 lFR0MxEXAX15LzijdTsAcQNJIzJm+bVKgQOP2OrvUU8l/3BYS94sri9GWexSEEHmpvGZjAMM1uu
 tu5xKqKV1MdsMHUR62w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX25enTr1NxBAR
 3FMhgkDjGD0OmuR+fF7piNHw/8q6dS6zgoUnTWG4n03HwL9Qh1rFQA1Be3MHW2QLJ3c7rXocYwl
 H10Dk5RKmo27bWblffjSRO6inlzNsEc=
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

Add maxim,max20754 compatible to documentation.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v2:
- changed subject to reflect trivial-devices instead of hwmon patch

 Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index 4815b8452a8c..5b3457ebf916 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -237,6 +237,8 @@ properties:
           - maxim,max15303
             # Multiphase Master with PMBus Interface and Internal Buck Converter
           - maxim,max20751
+            # Dual Output, Multiphase Master with PMBus Interface and Internal Buck Converter
+          - maxim,max20754
             # mCube 3-axis 8-bit digital accelerometer
           - mcube,mc3230
             # mCube 3-axis 8-bit digital accelerometer
-- 
2.25.4

