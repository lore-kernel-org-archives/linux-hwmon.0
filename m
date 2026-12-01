Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150393;
	b=eckxlN0JfMyp65kMVZ8OKwwtlqlAAuQfacN7kV9QpDSCSXXNyKeVRcd8pITXE2QmZ7vv
	 WZqQkMAxYMXZtN53TLlUaAKwPtHsp8xIURzlka0xQk1McwmawV6ow/6wuIsCQQp3pcl0P
	 6GGo2UvR6bTKXRRrh04CGxayyz0GvrYftwDqer5N3/dsRH/1Nwiojm5Tb2Ssa0H/0kxEb
	 TIxRy71bSXAeaC34V45Y15ZNIgol7NLXUo5+IMK5T6XPOIoWOffcg1nNHZbLTBEOQRWlN
	 TVp3+zKKsbcGxGaFRBsw48uY60rGBvvmSh4MPFWaFmnuUq6GhlnVKH+bWiWXg2lylIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150393;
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=77KuvuSf7jaDdJfQ49dPJk6PXr8FiWy6gTNpMvyFEm8=;
	b=Xbhv5S5lzdGN3qhZ03CaEpuHHChvo/n+Cyedecm3+ZuT6mVRIjl1NKm1n9AQZ34+t7M4
	 xWZTYeebFdaDx5dBCxloCAdmJAVcOPrSDkLlELD0ZIUwsOh+esb53iL/NkH5TCP/fBefy
	 quKvB/pjLHtrlcV0CaNI8e1+8OCSFpNgBmvyWLgzVklqtnFwCMtRYUhIDcS7oey6zIcnD
	 Ayflk+JzFK9s0cxiDI3SX5jvoWj40EdKfOOlhQnBxXII6je4j4dSzCxbKYmDdUeS/mzjS
	 46Djxlau14RzoQ0jFthHgyYpHTPLlBv5r7cNn5r+r4TY0Be9SZyPGmT5xvgYf6+1c3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=fDf89alT;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=PWWEFejT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676D6606A31A;
	Tue,  1 Dec 2026 18:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=fDf89alT;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=PWWEFejT
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1GVwGP145963;
	Tue, 1 Dec 2026 18:39:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=77KuvuSf7jaDdJfQ49dPJk6PXr8FiWy6gTNpMvyFEm8=; b=fDf89alT7r8z
	rQfelUjUGSNvXkgTJbijxUiRsdX/XmcXKzU8oKZpPz2L6JKjN7+P1r3xzZx6wlwr
	Z8QoYrVeqYgmlwZ+fC5Tn6J7sGBWeQvqNWGFMhxd/3ijQlF4T3eAH8fppuFhjoZ/
	CBhe4nqXjPNZpTC4/NiFcvoagXCsU3EaC+7HP9Wu/30B5wBU2f+JpCjDnUkFTwyo
	fdI3SAqEn/gns5MgPMLff9J8DY/QWMX+UWdfcU1HC/3BxAP3G+KvMKsOsztnQK9X
	sC1xZPSH8Q70qJqAV2+koX//nPUYvDME3SXnMQZf0rqABa3Qf7CQ6iaUW/Z5lmFn
	XCb4+WM0TA==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011020.outbound.protection.outlook.com [40.107.208.20])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4ja0f33755-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 18:39:09 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FM42/QjjpbdwS9NzEZ5PFw69jmO/NvxR5HEtmAvP+lOln5k1uEYEbRGyUoUm7maMBVvjAhRMl0tnGB/fHjecQ/bP5BC0Z4nOj1EZ8aGkYUvVMb5aO7XY5DSqbuONKs/q20JtKMPlHjc3aUTV31JmpFznvgKFB7Y+4byg6OZZ6OYFfzrZcLfXaRCRFNhI29c63+QSUQUxWZPQ2dIMa8Ty0U9SuMZqSVAalOiIGg+Lh6E28HYS9+dNcUeMu7WjtlKOdeuxE4wgQiWRr9LxHmJErpUFtgDPMzzwNUKIHbS81+bhRvwmOnDUxawu1pvZdkDAtZxrvcN6zb5Vb0ale8EG3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=77KuvuSf7jaDdJfQ49dPJk6PXr8FiWy6gTNpMvyFEm8=;
 b=lwp36TZBIyTyZAeV6eCccb+qIHSQ54vuXHWIE+UMWSpKjiP08rhoWvwdqkNIUTybtQwaF4jOuZROwI1WNANRfmF8eicbMSTnfc0pnxzorRKohHgi3GgJTvSLvA1N2XiBJkCjK5qwsBT4IsVcfALxAMkS9N3CQ6PDKwZmruVcRkYGlOMS31PCqcr2SF+xCZsbSgDd0xYQ+n/2U9zGMj4MfgqyeB9EKlA5PONhLdCUKmK+wjh9RJWEDzDI+zqr3S5yuN2lNf52grrVWVIC24CN5ledqam0UGoNVodnRKTfv8QBUgK1ElK7nNsRbffdMyc1OjluntOSJZp0rIunIcyblw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=77KuvuSf7jaDdJfQ49dPJk6PXr8FiWy6gTNpMvyFEm8=;
 b=PWWEFejTtq+nlOGFxZt+GUKMVRNgYpky2B5Y9MnbZwR9E2Ps0iyo+Dn8T0+OGXN95hYjG80w/Odtct9NIgt9UlbAppPHdSo69ccNCx21Rv0WwFvZIX3qXvGXk3gm5K0EaDilXm5yo2GcU7nnaIG97a+/9MTFliYDKF6u8qeMlyymg1E2YmPx/5DtF2WRlxSLtIOtjsk73CP0hkRWrCxBmIujvvcflc7iurJv3r1favS7rsP4oChLJueRG1tUEVIpmaRljX+cYZKtProZoV6g5K7aci/DbaQn1kmg2+j/zwFvHgQttpqAaGr45FOCRiKCZL6A5ZrGNuHVHjp7D0AaPw==
Received: from CH2PR19CA0015.namprd19.prod.outlook.com (2603:10b6:610:4d::25)
 by SJ0PR05MB8696.namprd05.prod.outlook.com (2603:10b6:a03:389::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:39:05 +0000
Received: from CH01EPF000BE946.namprd02.prod.outlook.com
 (2603:10b6:610:4d:cafe::44) by CH2PR19CA0015.outlook.office365.com
 (2603:10b6:610:4d::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 18:39:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CH01EPF000BE946.mail.protection.outlook.com (10.167.244.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:39:04 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:01 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:01 -0800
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
Subject: [PATCH 2/3] hwmon: (max20751): Add OF device ID table
Date: Tue, 1 Dec 2026 10:38:58 -0800
Message-ID: <20261201183859.2704824-3-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE946:EE_|SJ0PR05MB8696:EE_
X-MS-Office365-Filtering-Correlation-Id: 01d9a264-7f5e-4087-8dfa-08df4fda6083
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|30052699003|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	bftZcmbLjb+sAjS00Y44Eu9EXg124RwtTri94DOL1njvm/jqNuPZIes8g2yiuFxTDQkyEnuADx6+sqHcUNLjsJaPUtT+BkjY+6IXm6kgxKOD58GspR871kQ1/1fTkni81KLSVULtwD9uvOLgX13T74tABkKq28fM8BvVJbdTv4Oue88HLG0jChkhMj+i+UzsQfrweM/bDzW76NVPX8/D1lyPYztyZ6Yx5eP5Sg+pe2SzqunZLbc2GE01fhLiqg7CO2UH9MseLbU6M4RO7ok0UyS7UvvzN57fgpC5zT0VRQ8amSRkmDx5VUPNdhsSBKbktclIn0wR8RNtihyE2Qhu0PBN6cP9FbawO/WwD9mmRQWuuPtaPAUmjvkbCpHiItk0QbvHfSFJNz6roWzYS9Mv6dHieYTVRupFZ5YoRrTT/7tLcYh+vLNHWG38u28LurW896lAmyIH9SdCg7zd8GQXRIdWgiudV25RKXzQBDUf5VX+EpMgqzcw+5v4vDZH/a/OJKbaKOIGvY4KHzyKVgSx8xz32MDPiiJp4TLIupMPhIJOhfYNGL+Q6gGY+IFpgFdDyynFNVUs00Elpa3cpohucdxtqFlfyy6lzVg0+imTufAFhaTYL/1y1TjpCRc0znP2ha/9AKRMJynYMC8Ojm9bQcrppES+UO9+ZZAk4BQTmgePGsdR5K5j8L7S7zgq62cvVN4+BPQmkxNVHoxqKa6sxA==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(30052699003)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	umnmGVXqYn7J0tN0bWRk0C8EBf2c9i8z/Wj9F6dOeELGevl8+6mpeoZX9fp/l/03o6W01+eUE+x3j4y46vCZLZK6O8GDG4F5UrOXYHOlH+sizn5sVY4l/3WsZZ7y/A+U4TBF51KFrH0qSXMK+xaHRuX8s+wkEGrc4vRZhK5OemLUXZgLvHTUz/6WkiDA1lhSMbxBeujBHg2mJ+utAPfKq/OzmmJ9R1AeHF/fx14z9gMDznlWZ7W45ABVE6DHM53Jdb0+S8dQbP1c87TlbRAUveq5d+hoOCLzqVeq8NtgCiK2Ni1uVccUGdVYlmLEjQK82wDiybf1pTZQvxUdoyX6Cz442Xk+vNDNFTkO+PF7gI8PeXtnI03jJ4LQBERqFGDi4T6rPHIu7oWyqvrsHLjhQ5tb3eyxyK2C9VeT3rEZiVv3Oo4Kj/mZyU3+gVl11VAb
X-Exchange-RoutingPolicyChecked:
	H33oiH/qEb7lebti8c6s+9quCdulceLW6eGdh2iV/EUhL90TiQuLD3A8JLAxqMJznChjKL+H/3i9CXNA/nPeysuoFSya0XF1zeY+Bd6bAkQW3ZP7WgVtHH93E8FfydK6ECtLzGmASAa57Nt3w/uSfx/QnmvcD7zPfMxeUihKjxNWW7BlXY+rKzzGByvckPu4ENESxINGs8vcUuKNZdRcsqG4ucwU9ByQ5sgnrgP65o5XL2WMy6/68Sm/5Und/QaccPMfsLbSU1VmzeZMkrK8entAC6Uw1b91P5+tk0zTdm5SRCNRSFTrRhVPS9/CwSCvSe9nj5KDSMJXMVGfuNHulw==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:39:04.9555
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01d9a264-7f5e-4087-8dfa-08df4fda6083
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE946.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR05MB8696
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX/e9EW3tZ9FCb
 JdmWK0wCf4RScqkhFiqAqkf9gEmp+T7NgoE0U8MRFIy52WCZ6a1O2AkrLFl9FX45p4tZRmbmYGh
 WGQmJ4HqQZESppZRIWd+0xcTazOeYQxu8wiEGhQD+im2dxFupU6MNVwaie7l94X/jRTZgZMJWBA
 9cYhkuraKAiEZOF2FfM8BdfbjaLViKCEXhm+jUmXtuPFDLIt/Jk5q8fx1pk2C1TicxrXY87SFLd
 Eq3Ueif/T9PZFvf6lW9FPaqluftkkZ4qvYAaK/NMe3MHNGtJa5s5qCc3k4PG1tISQmpQZsV9wmD
 WCxyMd0nY2Ra+w5gSTAgXLebtM+Mi6T9/KqlOI9ByVp+4e94t25Du+1MKep9LQNymMfhJ0uf/Gy
 09XPEwC1NyEzlBb6gQRFLwGEoj7M8lrx/PuRZbt1wHsD9bhca/aeKBBXJeQvDeJpH6xr35bcarJ
 UpU0iFaFz+Y3qFl/x2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfXxrLKYWcWANx2
 /ihv6enkdGwJfKt532Ao1CRPGkkOkT37muqh0GOe3Qps3I3k4GWNY77GBRRPmEs4/ASR9CttXTy
 CCl+I7xY3+z6/VYinP5jXt1COX9SzqI=
X-Proofpoint-ORIG-GUID: 1CbmIs13_QI02lUbwZ8b2pFundbKhVQf
X-Proofpoint-GUID: _Gr47DLi0SEFefTGhsUQurALyip7V0v0
X-Authority-Analysis: v=2.4 cv=XtFvqlF9 c=1 sm=1 tr=0 ts=6b0f144e cx=c_pps
 a=KTjCFeyF3Vp3atYHcTGfzw==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=MvuuwTCpAAAA:8 a=AM2j61vBm46bfKdbB54A:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0 phishscore=0
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074

From: Debjit Ghosh <debjit.ghosh@hpe.com>

Add OF device ID table and module alias information to instantiate
devices through device tree entries.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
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

