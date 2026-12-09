Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859127;
	b=hYqACVYKKEXM2aD9zKRAb/A1c0AfXki4e+T13dkFfIjRgq9QKgVnNRO4/KWcP8Vgc3U/
	 BVO79nM+SbPCMg15x1HAFx7oNa+p04Po8abPa/+dS2bZJZZaCcxH1HMv7iNqnuIm6ayAp
	 ZXHY3liwvX9GVfl3IHHpCJL2LY6DN9F1YrLIS1bvAr4pJPszUbowbNdyLnsyzrl23F795
	 WIH6D6pkJUw2LboTlsdwPa/Ligy3GaqKJCNC/ngIWk+hd/IpQAe5lQ8UjM5lkau9R6uo9
	 6I1CjH04RPLXEH6oYw2zbWYTsyKX2o1n/gO9wgphDUxSKy699O5/n70lvr+WZGDUsHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859127;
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
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=J29Uacds7y2wHYUagJfJktYr4uNQogJVx/KuSsdKw6M=;
	b=RRx3k0DPxP6/ciV+qL/s0MZ/PT+vSxPL/8L0A3M3z5qeF4Am3PWffBr7ihVCwqKRhZBE
	 dqx5qvmLsieJnCpd7yY+lNF4VzG5QQi/cKr/H0i6wHxJb0sB6I6U/oJgOZrYGKDJbyY2G
	 VCigtyub9pFiZ9FFshsy+XxDVsrthl9O53kynZxTr7hFtmeyLNSYhL3J1PVKW7hn1u2VL
	 Zyr5A29w4U5qxkpbTXnDvZdRNvV8iCHyiXnZm4KyXEnDDM0t6lqSEQfhDHRwEpH5Ugcq0
	 bvB0ouXufasBWW5ysHPhLBCiKgrddP55EIV3TOtC9nrA/5JZa8W83LhJwFH+JutWHjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=tacgEpof;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=g+uw5LtE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA465606A31D;
	Wed,  9 Dec 2026 23:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA465606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=tacgEpof;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=g+uw5LtE
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KYVTa4031837;
	Wed, 9 Dec 2026 23:31:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=J29Uacds7y2wHYUagJfJktYr4uNQogJVx/KuSsdKw6M=; b=tacgEpofYuOY
	XoYBfzQRj4z9nCnB16b3QkGafpd7xCjBY0UdmK90uj9Q8u+WZcUUNWRXiW0jTb8n
	s0dJE6L8udwlTZj+w9iVKpc5CQxWum+1enwKbVVyt/23Q4XtSWlJCdEAZEz5Eq1u
	cBLSzjMH1Q0pSKl0LSLrtBGXXjzPZsVHQw8jJTRlLsaUoh/BRKZdkU/hbgIhYFQC
	fO0AvDqKfHbL4YWIo46GmCXAqrR4VpolBqofVgB9/o37gQ5LZORERbiZPYX+5CG6
	4PQRG00b+qgjvrWRHFElsuuGdtuULZLqmd24IsKkhIBpF0FiGDSqU6NVDDd2g335
	2ubGreZg8A==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012066.outbound.protection.outlook.com [52.101.43.66])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jfe52252m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 23:31:26 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gBhSAgfhmdnXwxm7xIl24MmwfFm3rX62iF/jn5j9dwZ5WZ/XPHCfH3BPLINPuy8BXJP3HHitOG5lZsIKSBAeeX0MwuhiTtfd1/Py6PU2MAsAmipEZdEfVoVfNIZkEBgDvB3rw77sZST0grKnus8iuC9DKmmNESs0AAKn98rY6JQXPAwDWu0AiPwMPw7v6vWdWWMlGzPXQbScdIH8a4+yfol0V1ySq3/35z1sdcrxcsMca1k/zPyWwTuRuRSOvtMeagz0g0rn0YQHqa3fiLrgEYIn0B1ELs21KbBQUwdv0lJPQkKKACJ+6I0aahvoDj0qV7zn78JXSekkbuO3aaEpCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=J29Uacds7y2wHYUagJfJktYr4uNQogJVx/KuSsdKw6M=;
 b=bZhSUV6tGuhAoIDjJ8MyRu/l/GxPJiXgdHPyXA1Vx1pJLkdzgnG1AVvP/wpAPtSSSUtwZUd0B7wytvLQQlRnkTgUf1qTb6/8+79C6CsO6ONIJsyCMxg3NcvXR/vJ0kHWWAp2uQd9qgFtXaliVPfwsqvZQbNLRTMwW+tgkWuyqkE4EyoQTZBTOoD4iX+3jNEA6WKNKPtosQMOh01kQTMiVOSAcWObcyEeZ7V3lVkrjOEJ9eOtlXoCgpP9mV2SJvhYvn6Y1RFC75ZHDkck+WA28gJBuFjv5rmVXULBuZpjaJgMYqd2RYZnga8T1KiiPj74NcKEtIYOfUe4Ini7zAxZuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J29Uacds7y2wHYUagJfJktYr4uNQogJVx/KuSsdKw6M=;
 b=g+uw5LtEwulspie5TtPCV3SGr06uNqZWyZcE1CaMZGHAgeLTtnPaWiXK12rtWzfmVlJ8H0hfl7GFKhqEkrVUTyRYLmOs+3LUq8/hdf1GjaYpIBYPXASjWpUAfndpf9O0k332+6eAXoozIjtt20PR8ecuQN8ubMeycI0IqQm/iWcvLzLJ/Nw9vqbmBn2PGzSTFJWrY4gAYNQ7lYzifmKMgct6mX+zmbw+/WJiwjQmmyIi8lUbcoRLnFlyck9gQ2CQw1Xc658SvEL6FW5X8ysukneazoGBY9g9Jlfben9swOhXqXhz28gJZj+ouCMnEO7MTLqTFCJpehvAvQ9lVWnk3Q==
Received: from PH7PR17CA0060.namprd17.prod.outlook.com (2603:10b6:510:325::24)
 by SA3PR05MB10345.namprd05.prod.outlook.com (2603:10b6:806:382::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 23:31:19 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2603:10b6:510:325:cafe::6a) by PH7PR17CA0060.outlook.office365.com
 (2603:10b6:510:325::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 23:31:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 23:31:17 +0000
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 15:31:11 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 15:31:10 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Wed, 9 Dec 2026 15:31:10 -0800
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
Subject: [PATCH 1/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device
Date: Wed, 9 Dec 2026 15:30:12 -0800
Message-ID: <20261209233013.3461244-2-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261209233013.3461244-1-dghosh@juniper.net>
References: <20261209233013.3461244-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|SA3PR05MB10345:EE_
X-MS-Office365-Filtering-Correlation-Id: 79fce712-00b1-4e41-5025-08df564c85c7
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|36860700016|1800799024|82310400026|261022105027099003|261026140227099003|10067099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	9uewlz6MZydloX7ad1OY51cUQx2ACLi8L0/WvZ4n7g8NJqz83Dk4nEmOOydA2YJYYEaVHCJj3ITV23HXQfPqZMqgO+gHcLemqDryZdqscPNCTUqKMFyMwjsXDMu6KwLFPJXd9rNwfAeWjPcFcle3437YUX+9317wDrIj93P/OFvDLcLDX3OQHWp6s5qd7ex0lpT/EN2GWqX7twGOWsMUCMjt0eRLjzl1P+0Bv99jdkhpaPCP+ltRxpsoTLo9siHsbLS0IbnGm0n8JxKRuH45ImdzmIxfkcTEeeK9nDBgWx7KCkqSqwPnnGrX25O1Ama5VmxeC0/DCqe/tTLRfh0bErnnvzXti5S7qKN84hbNUxb2HxqdcnpUXXP8zl4jzEeTX97Dv94mAhDAJsCfNpVbj4mLhQa0vAYBhZlkZC2Gc6Ew/Iwavg/gpm0pphFqdPxP5iDdTVLf33GAYcKS00zon8KyjsPKG5jIzcSCkKY8P1hhSFf+bmbvih50z/V2HI48jryONuR8xxAVYrKmaqrJW0QzHqK8nYmAoI16P8+ezL6BSS+aVQmYOhjgCqTyBtZOkSYcJHs4cTPgm5U3Tzz3rFv5uCJuwm7QC/9wB3flvTO+zrnnWasjKYux8BO/jgNkHAhfigSiJQr6AKjS2OLIj4tZJPZSxgIDa8GxiotrJ8lSTef3HmWdT6tfm9g2kbGItjHCLpd0fxlwC1v3mZeiYA==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(261022105027099003)(261026140227099003)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	miLWcQYEjiYOGzUIF2axsUDAKJLQuvwD+GLWPlV1Vfwg7ig4dnMyt3uc2PQ4wXKqK7+FTrPtbt6dGiV+5RkjaQtX3ydsH9YHwPOnEkUBUXBn3+f6nXmAh7JS9Re3Qwz/g93HvNWqSKYFEqMlQmdNYiKE0Tdnl/eKc3zuH4S68UpMmWJr7YX7wl+1iOk30XK4szmF6EbtPTbc12fWCDeXXqZupMD5OEI7f2Wquicu3+4FQfHPrB2M3WbfJYXyC4wWeFrynefchmdgzXBd/1GWLRcDKr+DsUNoOVqPIVwiw3X9Fb2UTRTyrm2OG/4XtjV+rcpJaS1AR9j3lbdpC/YlXHkUNl/0wzOBNdS/MNffzVBnO1tPwYgw544fkLaarTtde+Lj9SSe95BtwLvGxAia4fZaR4jzAS2M27ymFPgk7sTl3SfrYn+R77Btqn6GZn3H
X-Exchange-RoutingPolicyChecked:
	kQWvw7pDNUny/uYjTrs/GXQXuTBbDCyalMQCBecoSbtE2xCKR3b0PXTewFO3TDeyzhrfxQvdWfCu2NAEr0MNwLwx88Dsw4qDOf7KTmkaM4OUoXp62hcqMD8zme0d4Yt6H4IYjbUEI5WoJsRAARvtD3yb2dIV1eIza3eTOrcxbYen6I56x569gnj6koqddBzHKy253B9uHbkLQhHx/HMpPK8QotvlSYxtJCqMa5TImNAcRZXhVOPVkWbVGqa6XIKwAPpirzjpm3+1B1onOIZgnYme0kuN8FbRtfqhZ9VEXCEHpDk5p5eNHDXTd4JKgqe76eM4vrf1O2gaTExQQPVZ1A==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:31:17.1237
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79fce712-00b1-4e41-5025-08df564c85c7
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR05MB10345
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: TyVucphIX3Vy0BBcVrrTUtliP8oZOvYc
X-Proofpoint-GUID: vu23Im6cYFS92UWTX2uNVmB7MAeLxB6n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfX97+0qMhJ+baI
 wuF7HWmn4iJ1h14WkHtBcImXTiC38oZmROKrWzuGmLY6ay3+5+XKDPr4Vk4vaB6j6isoFnQRGFX
 K4pnWNbet/sGhvwUeKinQi5t7H/eY1+GYLT6PE/s7fDYLLhYiDkvOs5lr18W+KdDmBvb1pcYgQu
 uCFpaiVLeTv+RQKMV+ZdSigJW1tOVQ+pxOC1M2aPzkqn0tz4u/XLg1ip6rX7mquhf1kjA0+g82s
 S0GLgAy/ZGAv9eW69iX+YaYJDYQI5f3vjEAN1YTRsT1CheszHsPutBgAHRjp7ZUoQC3SUlBwXBp
 zd5KgCIcXhuWAUogtS82NodNIPOpI1yATbTfVfxttciblUcpkkwCNpfH6T/6s6FvkoiAYOk3eis
 pU35pmviKzyW16elswFl9wZR9Inek6vxa0PvMvH2f9TANKMRdVncpjENKbJ+y4WwjVBJ7bssRKB
 fI5iaQ1UlMOkNqJhOvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfX+XYjwGDtJbCz
 nqVfPNM/7Nzqvk/2teIaG1A5dmUWia+puP5EDS8ePrcGIiwPev4Uj8//Nr5S83n9M7t4tC29gOz
 oz4PqbccxQktfT10sY5aFgrHglrbkfk=
X-Authority-Analysis: v=2.4 cv=Q4NHcI2a c=1 sm=1 tr=0 ts=6b19e4ce cx=c_pps
 a=yPbt1s1ZvotafXW9/QH5sA==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=MvuuwTCpAAAA:8 a=MTp5rKlkrcmFNEt5L7wA:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 malwarescore=0 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 impostorscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090089

From: Debjit Ghosh <debjit.ghosh@hpe.com>

MPS MPQ8645 is a fully integrated, high-frequency, synchronous buck
converter and offers a very compact solution that achieves up to 30A of
output current per phase. The 'P' variant is PMBus (1.3) complaint.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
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

