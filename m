Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150395;
	b=SrUDmMQa+MHTSrXw7Q6pPWGcr6mPJnrpdor0CMAik72L8NlTi/xiqyeIX82lzZ6nRCn1
	 8QPAgX+1b8odutc0lV3YX6Nrs09ZoVia14viMF4MAU33XReiTKLB8UvzhnWMz1eYXzzic
	 x1vW/KJVTVTNg1zv8FEsIAiDb978hSoTW8FIzzTcZiHdka8acPbsH/ki6UvSZWqCNgvSm
	 zFocSa+GGPv9cjMrdKp2JmZFmEERNJkWK9Mt6AhLrO9zUCQ8AW0n+B35OQTTNDmxpkYhS
	 YKlUWwCmLtwlQ66pIwuA+p5Nx6nl7bdAj6XFuGSDv3gvFBCey7/05yaNmq5eIXVk5Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150395;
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
	bh=IGMzdeoAtT8KAyGZdAYFNXl3pYHIafL3mdORX0/Yhjw=;
	b=jmCGqEAho/sHzF866dnQpQ5ecbdlo7SY+ZBhPIeHw+3IkrT9Gdi60SmjJ4YiM3ZgRlrn
	 YsCm7bMcP6s93gvrUO6AsmGmsj+8MqfKQxflcyTxaSB/i5IwLLVogqih3mtLSok4+3D33
	 Od9PL+S/1gtJd+xxbkKcxHmE4bcvV1Y/LkkJZLQY4Q64FE1QQNCJu7xvnu8+iwpCuI5Qh
	 MYvXPBPkJXuKviILG4xhCatPvxvj2GKjJIEY74vydemhZ5svBPt+xK6F76O5eD6zR3QOE
	 1q9tMjiV0U6d7SrpaNLfd153RvJyfABnKUhagx1WF42GCkowzDZ1aXjyqhiI+SbNjVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=SjZd46p+;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=hp3czJcg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F963606A325;
	Tue,  1 Dec 2026 18:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F963606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=SjZd46p+;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=hp3czJcg
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1HX1XB3612177;
	Tue, 1 Dec 2026 18:39:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=IGMzdeoAtT8KAyGZdAYFNXl3pYHIafL3mdORX0/Yhjw=; b=SjZd46p+4bqg
	YOP0fvzM3KpYB+o3E8SEMSakdyYBF1YZvr1xXFR/z3yWGQvWotuKqT8LIHMQCNSb
	QiQkxy0xs1u9oS7YvExlJRR8rkQVLDl1h9wx1trhM6D7z5oAImRJ2TJyGSK/in9l
	O4qJd6fhQDt80FrDgJyea2SqHD6Q6GzfyFdYWA5yJdExQBeapUo8zB8aweLyNSl+
	lj94U9JJoMteEE7mBhlVoWVO+9Q+dLpwkBXDKAFT09CvrzlYBA8QB+Oo+3RnI8MI
	z73hDxX99f2KX70AnDiKlzTME3QBdkqu2KT3dnTwDQ34Hr7yPbsZMc/m8iOmlXfF
	k+3XMLl0ag==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010044.outbound.protection.outlook.com [52.101.193.44])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja2r08vnr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 18:39:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kddtb33BsMz+bl0tJ8NI4jfCKwBdycFfBpsGOYJCU1CWstuh+VCDJysX7/OysT7f/lIqT2jNEkShDdhQ7b1kZRfXkqq9EsFepQcSVWjCHOakoLsIqvvW56l4aRXy1XjcIbUJ561UI+8cnmhia7kBtchVJRFq8Kmta3JjBx13ji+PJWpaGYyAa2mQQfHdktg5OkrwFIPnd9/EJouCmJHnJukW5hRkr31YpAR2rvuAfNzpszdq5+V+oM7a93K1k9qeQw/DmrIfHJdJR1VGx0a1qNN8oeimqoTLfPB3AZ7JX/NMBscTVHu7x8E2MREXS5vcMz1BgnQX9abJpwDuFZpo5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=IGMzdeoAtT8KAyGZdAYFNXl3pYHIafL3mdORX0/Yhjw=;
 b=KK+GB04rLKDS/Zef5pH91cG+DfjnhL7exMoR/QM8aWSg4mpVBa+DOrIB8hnvKzX3cvFk29whTEVQg5X6ncApgrxNWMHgX+agp2opyPqZQvPwCvUQYKNeVkjBNxoVbYIxKpHmL1hLmrQFYmzWbxDmqvbLKR51GsM4ZHq42ywCL8KC2UgGb6kOibIvNOu1t6ib+MAWLRJ99wUNSj+gk8TdlhxHTNYGbl0YQUO51n/a0o8aLk7SpNV4xVGrD7LgmDqAXyhHwLdJEUHVv1qaCrC/9r1ORw3EG10aTt2IIqgDSXBQaqIgDHPoD6tGVdYGUwxc3IQSkRli9r2Wgt2wJF+ogg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IGMzdeoAtT8KAyGZdAYFNXl3pYHIafL3mdORX0/Yhjw=;
 b=hp3czJcgXhad75T4A1CD06qnsSEUmovfPT2M2n1HCaoTuhpimwx5sXvATGObmoDNsXV0bcV/8x/LKEBViYhS/L+cdlw8O9UHERXGNcrtebA2Izgm6R9v/rsYC9TnRx/XJz4bEXhv+yaKzUXbGQUSClTo/J+0qSYudVwsL7vwhN5e46k8nFwJpik2lY3F18SSLUCRCV+yHnMW+J6NeMLTyRBH7lI0R0ZfbcmDkMY79J185VPNsW4cMF23vwP6oPBrEVwDtWc7ipcWw0uWOFdt23N3fyUZkwrSMAGmOL/jOtdow2BgpD/JZjHTMNhfWMe7vxNZm/s0DqJy0oJvH475rA==
Received: from CH2PR19CA0021.namprd19.prod.outlook.com (2603:10b6:610:4d::31)
 by MWHPR05MB999518.namprd05.prod.outlook.com (2603:10b6:303:2a9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:39:06 +0000
Received: from CH01EPF000BE946.namprd02.prod.outlook.com
 (2603:10b6:610:4d:cafe::23) by CH2PR19CA0021.outlook.office365.com
 (2603:10b6:610:4d::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:39:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CH01EPF000BE946.mail.protection.outlook.com (10.167.244.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:39:06 +0000
Received: from p-exchfe-eqx-03.jnpr.net (10.104.9.50) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:02 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:01 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 10:39:01 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH 3/3] dt-bindings: hwmon: add maxim,max20754 compatible
Date: Tue, 1 Dec 2026 10:38:59 -0800
Message-ID: <20261201183859.2704824-4-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261201183859.2704824-1-dghosh@juniper.net>
References: <20261201183859.2704824-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE946:EE_|MWHPR05MB999518:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d9220ad-709a-4d81-9854-08df4fda6147
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|10067099003|56012099006|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	rWlPr2WiKPUanaTyYMJpRjJ1hJGOfKpFo2hFbLDzLTW47YAMV8L0vsyHG0+C9xyfhf3PkBPiRv26S5qei1rh+XNd+oEa0ZW+qApWYzEMc24w52+3j2NVecMBEGFd3kQ36oY0ZaX5fD83uol6UvOEiXKA8SPww4tUGsDyePlsjBu75HUmRw8944IOcv9qfDXrCeKD7i5ZNhPBIXvHonIDwcosTGxEb3XcrVGtoPmUB1khtfY+gogo8GXRN/KDiVTAKQmkyGW9KSQGJQ6qRkP21XXQ/RtBAglTFhsSHB06CPK3/3kTAhyhDlXTfSA8HdER97kjSlzfe40d9KLsDXvWblN9Gc/GxqWMknr84uHYskPXBCptB40wDjQFUhtGUlut515T3C/GGlcXABZFlrD78QbWxDDJOfAas+ibe2AajCZyruHrM58+RsUX6QVALEZ6kpKFZXlULTbVMFmOQxY3SlNdjIQOf58QfokMbS1Ib9lKHMTWHkqxLGBbR0vkkdsaJlICsCzTKmwfA+5BX7X7hfaQGPzRjJApKhOEqftujWowkEmAs10mWXUCTjLhtmTy0Ce/LkUbAsK/rWSTXccZG3KGx/TZG1OqAmH+lau4r/iHBQgQV0YuTfWsydRrjrmrPHqXt6paLrP/ri23PHffRL5gy1NnKHM55Mv/j9JVgIQCpo92kavkpSSSy4HoFA/2dYc3qJlM23WPpvRAj582uw==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Yhm5LVBY6E0sdCmpplpRWybFPJF7P7x3E1EeY6exbUBV9VCvUFDZRj+Qg4DLed0fQdS14uzuPcOVa772TSKCtrfWyRV8DSaTydRSgwimSFQZkqO8qt3IgMcXKDTLkGq3b5nldQWIr4z8C/2PYOyEf3eKcX0Sh+nQk87gdlMv7ailZ8spOEaxpErARQWgHChnoAN9ceVkDM5yK/kehq/w9qf9Jc3Rg8vicLzo3FmibbdiSwfYDYaVvL3v/zly+tzGakRxvl3LN2Z/39QionOliMHikxWKEdy5cmcyFdpsjSBIBgkX79GCoTSWZer1rk9V4gyWygvRjQ7uaN/P4H9NmPCN7XvzWRIMK7PYKglflu9jZCqdL57Iau7Rn63gGamq6uydVHah4cR8LqLSAXC0t4EltWUNPDobodSWI0PIkCQYIL+K4XbHp4aTfH4uDqWm
X-Exchange-RoutingPolicyChecked:
	bskpTQrmcW27q1X7FURGjdka0sPsCd96ehMLx5stqO0roBqAAjELcytrBynIZk91g2zvMIhd/rYkl9dBUg5oHHGOsZNM4L5OsG4g1JH49br/kEA0k0w0NyQ6lwHiwhLTAwljSEhhBjaCATdtig6gaAe6uqLZ/1+idREaElw3b4k4dIEBSDuAOMcW4iPkuzOkYt4uIZSqRl7GpS6paK/8ohaKOanKeU53JIoIO4/eBSKFnxMYsQZZ2wOcNOs3GGbepPH8dS45j/gsdUWl0kcc71BM7z/LmGRzT8YlT9kLpUVRilASech2KZIA/TxvCMzO7T3mvDip2fAzutNeHo4Ydw==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:39:06.2399
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d9220ad-709a-4d81-9854-08df4fda6147
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE946.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR05MB999518
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=HorjiETS c=1 sm=1 tr=0 ts=6b0f1454 cx=c_pps
 a=8M1/PN84ODQM9BgHet7h7w==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ModqzXLkJJ0tFyq98apW:22 a=MvuuwTCpAAAA:8 a=jfe4B9wozX6hrU8P5YcA:9
X-Proofpoint-GUID: 4OJpTljeY4I99NmCvmtaWNadxBkpiyRy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfXxcc5tREK15+d
 vZJwMm7JjZ/z7Dzf+ljdXMRhi/WlG67+lzBtV6O0gp5n+Ga0Kgsf4WpAxverMW8JG3V7FYb/ucV
 MVJ/7mZvXP3DOIVbdtnK7uPAM6y0u/A=
X-Proofpoint-ORIG-GUID: nTU7SkGfubZ9F4yZSL1qVkSNne08-9PG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX9RH5zIqoQWwi
 4grpQR/9K4FDFOqIyySUp4izQuuqJxJwNioOaFv03XTk3aUWo/CD4Bv2VuCequ9Vxm06lCqfopz
 1uPmfxH05vj8xxFI4UCjaZUQ2l/dBC1qE13TBcyuqkb4rgzTdru4TfosyhaP/9InANbrPgqgFpM
 ZH3X4N/87W3ARAx7kSfaut2if6hcTYYNy+hNnl8d0LDSGqArR/5TnLC58YDOU849sXSwhtm2Z7d
 tMg006y+TcDAE4m+g84G3sdihirLIlgtdICkBDaaHnUp2/jjuka0K7LvR/X6NjlYmIQa8OT3iVx
 kMhCtJOwCK0DFFD483YpfvrYLN/ETD+ME4PKEnnJtWvcuzIGzgfdlnxfnZXckFAbLUkE3cZioRe
 48jJfH8lWJqbe5XOu5pI9NDyAO7iCYxu9slXEqOwgtocFFRmfNbuZtNrimjuJDGPCKjs2g07bqa
 815jmd1zS+pWKAKitxw==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074

From: Debjit Ghosh <debjit.ghosh@hpe.com>

Add maxim,max20754 compatible to documentation.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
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

