Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169131;
	b=j+Gxtq7fj1gUYg9YtNA9g/f8Hlp0h88q4bgGZ6xvcohV4EN3F43RvV6VwO1gW0Rd9yfa
	 V8WZugJ3/880vMc5QQFfx+b6l+pIPq2KysBUf3iRCwfvn+IAVRJN+WG3UeVyKG3U4eC/E
	 XyU4iFqjVmrpKhMbZq/rlFMgISTH6T1xTOPp9x27cjLstOfV+zItNi3x1E3tzp44eFF9R
	 pnhMBL1z0PciMwY/rwRpeEBLeY1TUIFxIZh1pN+ApgEpi12YFO0VWcKgdAn2pN2xaXmFb
	 Z6KJ4lyvlgn/9xcCEthrsvieVh6IpiSA/RpnXieqd/oBRUdkqbLoKFJcSMKcMnhu4AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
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
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=QPkpxvdjAqKKIlFm/x42Oeo7EV+uSPtZdvd1ieuWeyE=;
	b=HIsSzZq1UPspqJ8OJSw/JgJpF5+3giJBPtQEuNARxBpB0aaToosfQAiyeQNed/QFiSnp
	 Pmr//rB2YOTSYN6ivVTVN+cRBmk71NYNJlv7gF40uacj3NtFhvAiol/G8sQYCi/1D3oqs
	 P58BJAPwHShlQQ4FXnx7bRd6lumvUogafK1308v8sFSPsDSfpuZWpCbu1bBS2oXDVApIE
	 nNT2LU5i+VEnC0SM5AZMt0W8uNE81ramtukuv75JXxhU63AlUzNzkJ4NbaqdZ0WbBIZ5g
	 2uAwE4LcFgO0tEX2if0QEcfn5/AADFF3+TfXcPA/s36DgDuoqmw5lYGLWeFXFMStf0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=oYhgw0Kf;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=TShtct9E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85D260A383A;
	Tue,  1 Dec 2026 23:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85D260A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=oYhgw0Kf;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=TShtct9E
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NUCaX2957324;
	Tue, 1 Dec 2026 23:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=QPkpxvdjAqKKIlFm/x42Oeo7EV+uSPtZdvd1ieuWeyE=; b=oYhgw0KfMOXK
	XIXb8XsrUh8RBd+j60zHU6qLFduq6PlQmtnSv+C6qxasFo2mwQ9+3llfjEVnxU6L
	O+Ed3rkgrft4mhcUZBD7R8ucXvab81OdLsLTXGktEJ0mozS5wNrId2tLZLp0yJrK
	yzUE7PJDCGXcxzT8LTpuQLAvDPwygh/nQWQNQ1a99fHJOn3QB0vE/n6ouluI2X35
	LG/ZCpTpTkRtDAGL242OcMyWSygbMGpHV7s2qDYeN3pBzOgHTtv8J54vfmuP0Igz
	8BTIDIyKxrjvn0J3VFpdEcNcJU3RN+flnexav5y75s+TniFzHCa1ihxt1srEuv8X
	6SM8bTjqlw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011048.outbound.protection.outlook.com [40.93.194.48])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja61gspk2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 23:51:40 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B/CleStKRG8WAZdbkwT9/2WBO+OP+mZo2vG53YkN0Wf/rOVcFtXzQ0VNOZMzR4HjXrHdxfe6Mk2Am2dKHm5JpIpIzzm+4YbjBoaZlkSNvN8UPla2c+xsjtcjy+FA8S62AN818XqUrjAF1nM7iWPjOOYyhiP4zBt3HTcHgeMNET9tTPQea4Me19K0QLkMda0hQE2+vUv8YjoxkA+B11zyG6hDr5v6i4VLpytmN0gLgbFN2FWVVrm4YQVFpRUP6RP+zonk5VeSrEIGdgHeR+CPAUUCWyHCNUW//TeWDIeZ5pmMa05V10JEUy/xiZ8HzD0lnS4inZ6ZbOAxDI4nux3wDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=QPkpxvdjAqKKIlFm/x42Oeo7EV+uSPtZdvd1ieuWeyE=;
 b=EjVDAPxnEVLbmZKwHowqyAT4JgtULYTjTQw42grdFGC8asddrzDICBXfuT+g4O7zRE/bX3BJCVlaQMFfYVn+V5yV3+VSQBWA632SSOwKN+XoPQOHOIL6reRIzY69QugA/9F/F14U7+IEZxLvSMxMnBtWzc27kUGw6dME6avYm0xE8aWM8Vc1Dt8HZLtixTmpinf09m/QmhANl3P4Vhi7cfUCmyz7hJEpQHa2onHYFguSnFQXz1cTWD/SOYMt24VcArGh/8nKJLDaqv/R4kTrC35wC0Yv2MW2/8di2ZvOwNQEDGKZmp2hOOJWEgnD6b+nuN6SZu3KxZu2qa3H5+D+lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QPkpxvdjAqKKIlFm/x42Oeo7EV+uSPtZdvd1ieuWeyE=;
 b=TShtct9ECOQTPFNGDZt7ZeTCi323l2XGrkDUe4+3IGClgLrCNFhrjJr3pwdOTNjU6i3lU7v2c2gnkRqwyBHhumdPMrD9FbUfxqOjdd+mYUjpus6DhIxbH04ZyCzij0FTBPpX24JZJ6XZBNuTt/nGA92x1+ruhDDvsq/NNDLPXZq1DuPRmHPsX6cyM0qy1F1+KKJ2RA4onC4YPbI2kivpfT50hkX47wKU396R9w26jMrr/PXuv2GRUTKcsHVeBsAa8vY9DheEeGQrk7OqPOOMsVWZDc1uU4ICkfPnyVh5RX35EaiEcSk+Ca84ZPK6PzYuuu8M4w76luqv1to0kuesNA==
Received: from CH5P221CA0017.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::17)
 by SJ0PR05MB7579.namprd05.prod.outlook.com (2603:10b6:a03:2ec::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:34 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::14) by CH5P221CA0017.outlook.office365.com
 (2603:10b6:610:1f2::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 23:51:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 23:51:34 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 15:51:29 -0800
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
Subject: [PATCH v2 1/3] hwmon: (max20751): Add support for MAX20754
Date: Tue, 1 Dec 2026 15:51:26 -0800
Message-ID: <20261201235128.2800551-2-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|SJ0PR05MB7579:EE_
X-MS-Office365-Filtering-Correlation-Id: 18b7c109-f44e-4e6f-ce44-08df5006080d
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|7416014|23010399003|22082099003|18002099003|3023799007|13003099007|56012099006|11063799006|10067099003|261022075727099003|261021135927099003|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	JvWefkWLbF1MhPmICMKl/HuYBEJYvEbGO0O4o84uWQDp6iaZsmG1xpvsMU5a+jbe8dwB+82E5qsVkcf9Ey6Cs03FR3S9CyfHdwBpkaEDzcqnVHLsl7QOPcA07cjspxl8uWOZR1HU5RWzWWZCb+UP1EhvYwZvGj7qtmFibCN3xnk3vlqhy1lS0iAwjn1GnXtpkZWgr7p+QMgzD/yHqnydV80bV/VKf6e6d0Zo4wU284oEHHuyd4lzxu3cqkAOxG9WAMKh5Cnt1NXi3vkGcaWsbCFxSakOhlEyP4zjjd9TfJvx2bObjKS59hGOup+XtAofDal3ynwjLjfc+8oFUEXkPk1MWQjsGGfe9ipkhrUOb3v2l6GZu/hjKkYM7jCOFa0CsDW8lPwBwhv14HtU/9rP2UOgcZImc1u6IFEQdQwTM/VhLvo0sBRblHcRPQrTMIzs9R14upRDYVQ4Opvi2lc+Z7pjCyCjjR8rcEvq9zJw641LZoo5RROKZ5p8oBde7bodOvhDqLEYdOzG18u3uiX0KquIaRcTtzuPnZyIqjz19jVGA9poB3sqZ/orzj7zsiwymbjykkia7DT9vxab6KIcdEJillCqfq9sFspiLJHt1CeRLZZEICvX7tiLpEMvNvKPo7X2Vx/+GEod0msPcsnnio3BqAZERRrcYZXm7siW67U=
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(3023799007)(13003099007)(56012099006)(11063799006)(10067099003)(261022075727099003)(261021135927099003)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y8J6CASxtxl+GnYqgF++3K11k3jTP4T25Q7YO1+kxJ9fLBLVRMUleQofh+YD2LjCAk7VqoLzhe9p2jJxZApyjcPW9t5WmhvGNgBuUOyZgBN3KJolt9rpr3VLanrP2F2aRd6zY9y4PIofo3QLQ88zkE+9Vie+/4bGDHx7S2vgOa/h0E7hHM9XsUdqNgRLrZ9swr5s9XcsXMRxWAH57PALfbUPqRKWh9LiXnyU+FFLurtAUAKk+5MvHlUUonlaMoVU0+mnUinj82D7uAlDXf1cDLP0wjsM/v1YKwGwiugqd3+aY3i9qni+Nfu47ftVpyYKDTeUq0zcGd4y15z6SjqTPxYVujNN13NnPNo9hoR37hsLKwR99lazfYRLQKryDiNbMDFd2+WGlbtXyUOP2lMB7G/oqpnIpclWnU/O5fX30b4IoLFGdmCL9XCawUI1bLhB
X-Exchange-RoutingPolicyChecked:
	hnWvCCSKhifjA+tljz6sJYZQczHSDfm0K72GJUPgoKnEvRyX5vJ6wGHWLqOg07KT93WmUT/oMY3MV2WAX7/l10E5aPUoE7d9iotnQAoV2kpG8aZVAbqZiChMqGj2JUlx0y3ARgHwtI4oQ9SZ1lDRVma1VMJPIS7H91nNebM9+iQzS81M53tW3E/zo+i+5NKyxSpy3LNQGeELPMWcQFK1x9Jf03lZFXtyrA1Sh1ifVwt2afzgoD3E+vt290gJeuaZM32fH8dqlMdCgxOoDimC40ZW7IJIbhjJX921q9gt/x6pdPYgpw7y4iNjK8HyYr8ukvfgX0R+powRgBwSBqK1/w==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 23:51:34.3733
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18b7c109-f44e-4e6f-ce44-08df5006080d
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR05MB7579
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: rRC8UtLHFMrou-driVoxzVvBAPk-0CsR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX1lYoFd3Wdxz4
 wYWTwxSGm6sbRYx/zeDQzhkXc5tv9ReFXJ4vZuxs3Jo3sjcEo7U15C8qbJISwnIfdwQWqngCkQ1
 X1fwu+P7S2mWrfbjSSNfsUy4Ga+HeY4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NSBTYWx0ZWRfX90BZucDyoVE4
 bh7DetTgf7zF3jCZmWSQ6hXYswlL2sVhf4CAcQGRmn8880uqMWI1SwqmXSG53OzUzrSM1ghlz/c
 oNotRP6S9So/txU1tFcowNU1vNbrUQyT2iCDjEmxXJJX49xzWC0yVed5Vn8sSGQrP4Ieb+GZvfz
 TeLXdh6z3crX3e8tCFaz0Kmo9qXB1Jl4+o9NRWSTJhR8PQgQQ3IXBK4+6jjU4Rjn9Rlt8Kv6dxb
 sTYXF5tHQByVlLsHrviEgCOZs1GuGIn2FwaWgmxuvSkGYr6wAfA5dJl90T7goCDPf5B2hxxP/+j
 Ddl+mJb5IchbOgFZ3zFclJZJAy96YEHpF+US7rS2VvOllIR2b/7WQbd3L2dTGzijBQfaLIMg8+D
 booMLJdi/IbEk/XkXdC/SwIsk7iqVcq++l2T1rAu4FJTzV6AfVotD8UTlG6f57hmDSrBJKcyKGX
 loYT+mhWUMM4OJQL/qA==
X-Authority-Analysis: v=2.4 cv=Mcb5KJ/f c=1 sm=1 tr=0 ts=6b0f5d8c cx=c_pps
 a=56tib/hgGBcemyuyLZC9AQ==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=jtbBNqsHAAAA:8 a=gAnH3GRIAAAA:8 a=OUXY8nFuAAAA:8
 a=MvuuwTCpAAAA:8 a=_jlGtV7tAAAA:8 a=FtRrT19Rz-bRcQbXsK4A:9
 a=RWaeYqt-Cn-VcsFsiLGo:22 a=cAcMbU7R10T-QSRYIcO_:22 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-ORIG-GUID: CpiLkxLVce772txqSfTS5aJfyTJOJiWe
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010095

From: Georgi Vlaev <gvlaev@juniper.net>

MAX20754 is a dual output, configurable multiphase power controller with
internal buck converter with PMBus(1.3).

Signed-off-by: Georgi Vlaev <gvlaev@juniper.net>
Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v2:
- add documenting the max20754 in the Kconfig help text
- add documentation of sysfs entries specific to max20754 in
  Documentation/hwmon/max20751.rst

 Documentation/hwmon/index.rst    |  1 +
 Documentation/hwmon/max20751.rst | 24 ++++++++++++++-
 drivers/hwmon/pmbus/Kconfig      |  2 +-
 drivers/hwmon/pmbus/max20751.c   | 50 ++++++++++++++++++++++----------
 4 files changed, 60 insertions(+), 17 deletions(-)

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index ddfcd077d96e..f6b489260b30 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -173,6 +173,7 @@ Hardware Monitoring Kernel Drivers
    max17616
    max20730
    max20751
+   max20754
    max20826
    max20830
    max20860a
diff --git a/Documentation/hwmon/max20751.rst b/Documentation/hwmon/max20751.rst
index f9febefce02d..9ae457355f0e 100644
--- a/Documentation/hwmon/max20751.rst
+++ b/Documentation/hwmon/max20751.rst
@@ -13,13 +13,21 @@ Supported chips:
 
     Application note: https://pdfserv.maximintegrated.com/en/an/AN5941.pdf
 
+  * maxim MAX20754
+
+    Prefix: 'max20754'
+
+    Addresses scanned: -
+
+    Datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/MAX20754.pdf
+
 Author: Guenter Roeck <linux@roeck-us.net>
 
 
 Description
 -----------
 
-This driver supports MAX20751 Multiphase Master with PMBus Interface
+This driver supports MAX20751 and MAX20754 Multiphase Master with PMBus Interface
 and Internal Buck Converter.
 
 The driver is a client driver to the core PMBus driver.
@@ -78,7 +86,21 @@ temp1_max		Maximum temperature.
 temp1_crit		Critical high temperature.
 temp1_max_alarm		Chip temperature high alarm.
 temp1_crit_alarm	Chip temperature critical high alarm.
+======================= =======================================================
 
+- MAX20754 only:
+
+======================= =======================================================
+temp2_input		Measured temperature at TSx input.
+temp2_max		Maximum temperature.
+temp2_crit		Critical temp2 high temperature.
+temp2_max_alarm		Chip temp2 temperature high alarm.
+temp2_crit_alarm	Chip temp2 temperature critical high alarm.
+======================= =======================================================
+
+- MAX20751 only:
+
+======================= =======================================================
 power1_input		Output power.
 power1_label		"pout1"
 ======================= =======================================================
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index 391d49ecfe4e..edeea6cc2f16 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -397,7 +397,7 @@ config SENSORS_MAX20751
 	tristate "Maxim MAX20751"
 	help
 	  If you say yes here you get hardware monitoring support for Maxim
-	  MAX20751.
+	  MAX20751 and MAX20754.
 
 	  This driver can also be built as a module. If so, the module will
 	  be called max20751.
diff --git a/drivers/hwmon/pmbus/max20751.c b/drivers/hwmon/pmbus/max20751.c
index e85676433dca..92103ca5b575 100644
--- a/drivers/hwmon/pmbus/max20751.c
+++ b/drivers/hwmon/pmbus/max20751.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Hardware monitoring driver for Maxim MAX20751
+ * Hardware monitoring driver for Maxim MAX20751, MAX20754
  *
  * Copyright (c) 2015 Guenter Roeck
  */
@@ -12,27 +12,47 @@
 #include <linux/i2c.h>
 #include "pmbus.h"
 
-static struct pmbus_driver_info max20751_info = {
-	.pages = 1,
-	.format[PSC_VOLTAGE_IN] = linear,
-	.format[PSC_VOLTAGE_OUT] = vid,
-	.vrm_version[0] = vr12,
-	.format[PSC_TEMPERATURE] = linear,
-	.format[PSC_CURRENT_OUT] = linear,
-	.format[PSC_POWER] = linear,
-	.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
-		PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
-		PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
-		PMBUS_HAVE_POUT,
+enum chips { max20751, max20754 };
+
+static struct pmbus_driver_info max20751_info[] = {
+	[max20751] = {
+		.pages = 1,
+		.format[PSC_VOLTAGE_IN] = linear,
+		.format[PSC_VOLTAGE_OUT] = vid,
+		.vrm_version[0] = vr12,
+		.format[PSC_TEMPERATURE] = linear,
+		.format[PSC_CURRENT_OUT] = linear,
+		.format[PSC_POWER] = linear,
+		.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT |
+			PMBUS_HAVE_STATUS_VOUT |
+			PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
+			PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
+			PMBUS_HAVE_POUT,
+	},
+	[max20754] = {
+		.pages = 1,
+		.format[PSC_VOLTAGE_IN] = linear,
+		.format[PSC_VOLTAGE_OUT] = linear,
+		.format[PSC_TEMPERATURE] = linear,
+		.format[PSC_CURRENT_OUT] = linear,
+		.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_STATUS_INPUT |
+			PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
+			PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
+			PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
+			PMBUS_HAVE_TEMP2,
+	},
 };
 
 static int max20751_probe(struct i2c_client *client)
 {
-	return pmbus_do_probe(client, &max20751_info);
+	enum chips chip_id = (uintptr_t)i2c_get_match_data(client);
+
+	return pmbus_do_probe(client, &max20751_info[chip_id]);
 }
 
 static const struct i2c_device_id max20751_id[] = {
-	{ .name = "max20751" },
+	{ .name = "max20751", .driver_data = max20751 },
+	{ .name = "max20754", .driver_data = max20754 },
 	{ }
 };
 
-- 
2.25.4

