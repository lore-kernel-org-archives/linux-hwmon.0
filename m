Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174901;
	b=pfhHNFC28GWbtix+4WSvrunOZN4NEMhf2zj8amRoPoHsDk/UPJ2HxgDHqaxoBd7NgGsT
	 VUkexW+hGd0SF0y+eAETaTPEj/hg2OpnUhrxYaMO9SoyLmgEkMsfT/GP+9fWYB1Z7gupE
	 v4woVWRxDkKV2c+0PFUdxOShkPU3oCO3KjYcWlFHTShWoyN4DiQeJUakU7zNAuXm5TZME
	 uA/uweAe6ASuvq0JRqA//sPrf2Sd2LobrPM6AMILF7TztNF16GImcVII4ko1bpRTx69DD
	 +qVpn0Bi/uU+CxSKi0ZUrEbiRsXI2yAOGHakYBAxWRzL+CbKb3ubuRYcUlYkEMU6p8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174901;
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=WgXIOU5Aqs6WkMqtkPuNg1fyAkETU5CMZcw8lQWWID0=;
	b=33ejT7hnZjo5EKlm+eSnspkZw30yO2aFF8lbcXDYQ89snonsbuLpls/3rHv8pVmY4MI+
	 eTq6XA6hs189O1g4Tc5CGUJ4EM9ZJzTm6N8Tebrb1om5ljRmJYcaRnMsVTOVPZIySe7CG
	 7IEGlfT/+Yyq4Nwz5yUdkcABO7h+VRw7edtwtfV4BZkchS/xhDiFTdU0mXFUJw/ym5aoK
	 +TM72HLt5ZI+RgiH7z125LGTUuDkO4ht5XTisy29L2KfJ6Sq0jwaMsnoNLr82ILLfyIkA
	 j6TkB/lpYfRbU/czxR0oMSj55Z++fvVHc0wGk6PBeGo8AehRLzj8STXfC4MEO1uZG5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=PsjLgL9b;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=LCvj2iO5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F63606A32F;
	Wed,  2 Dec 2026 01:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=PsjLgL9b;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=LCvj2iO5
Received: from pps.filterd (m0134423.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NTHcK797627;
	Wed, 2 Dec 2026 01:27:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=WgXIOU5Aqs6WkMqtkPuNg1fyAkETU5CMZcw8lQWWID0=; b=PsjLgL9bLQbR
	AujFY9cUgANCbd89RZutSv7JXxAHCPezyb6yqsgJKxoqQAIFwTQpEIX/jAu3hN8L
	46XiieZCYN/UV2MM5S1t1pEZmpK7l2rrwh5Aoc5IPmmEG7np78M5zfKgLMF6lTQt
	87lvHH8B/LKFsNbchT5gQwYz6rfQGbuKbsvAOW4GcRXbTeQPfEcaAug+aemz5tnY
	zm/3k4kF/+KawhaERLrjVSxZLPPBgOYw6BnpwLhA68uXWRAw74ezhReb5o9b+7oF
	seK5iBMY5Yc4iOwR3Pg/A4+H7Cli6UMYAvs+EUa5c6cq5tShNOPw83+fRL7FdHeI
	wn3PRv3DHg==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja4m4bxu8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 01:27:56 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p71BV/Vfw7ydgt0ykXI6anQBYfV2UJJpLFrzabG7Q7k915twNlKimoxUj+T9ReqXe/+rkfx/kjIRnk8UNzoqXEU8XvnsiTny4JS85FqK0v/Mq2KzcK9SYs7b1rDpRRVblG8JPy9aQyPCVxGZybY+H7j+nr5uNNKeuX1k5WbPHimonWiV6dTIoYbUYIaqO0nQ76F9OcfetZ28sq2jsQZPNnvC85OziLKbOPFhL7ELcGWrJilQaWIrq/mvCUJrVRh/kKZUh+v8tg8pPMbsykfwltJ4N8zs3qxesdingq5ZnlEg43JIcn+n5y6zZFBB7j6fz1ojmwV5ixMKZX9xRFm+GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=WgXIOU5Aqs6WkMqtkPuNg1fyAkETU5CMZcw8lQWWID0=;
 b=yillLdd8/s4dqduoL8Kb4GqmknUO+bReERFXoZcortYreSPidBTIhc+L3wLrgoUt+xNCy/c8crs5Y0bJMFHMu5FavXdHaIEtIQLJ4+aoBrrPNOTgwiPLwqPqHrWibHZ99keAdTmuju1gkNRfRJTGsVzgK2fzsczk7XlkZoIxjWjewgYPVYbJo4clImFcfHJUC4i9wt9aiguIOQSabT/8/yBv7hNIXX/T7NAGgcKQYeoM3ty68tybXGgOw87LJ2WRhabJXaCJdMonpFoBNJTgxXLb4rkFJFFauBK0HIxPBgtIH5h5yefjeIpGikM4+dUzEyoQzWByhrmpOxfCoA5fBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WgXIOU5Aqs6WkMqtkPuNg1fyAkETU5CMZcw8lQWWID0=;
 b=LCvj2iO5xWefZ1ur9oL8ZegSvwQLfFuJYd0XEfWj+28TG/lVlJew2N3c7nQV4FiYml6qkBWB1REbdgE8U/RsnHz0SAjwM3ugvvbyvJIDE1oVIwR7xFgCVp6Lmas8B5JykzeksViT+j09KDCWA5VLYQccAn3ToJa4UC4cOYC0a/73TPC+d8Z6gmCb5mr/oJWa0/5eNadMqbm8m6L43yTsITrY+7CjqlmD2r9bQq9W3mPWVP65DQwsv6Py2Yu5MNMWyv9rj/zg2z6jl/9aXhVPEekreF60iswuya/Pigz0sIt+PEaBIekOtxyfv9+D2D5FMu+BRBi6WAWMOozzOJhXYA==
Received: from CY8PR10CA0030.namprd10.prod.outlook.com (2603:10b6:930:4b::21)
 by DS4PR05MB041924.namprd05.prod.outlook.com (2603:10b6:8:3ed::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:27:51 +0000
Received: from CY7PEPF000000EA.namprd04.prod.outlook.com
 (2603:10b6:930:4b:cafe::3d) by CY8PR10CA0030.outlook.office365.com
 (2603:10b6:930:4b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 01:27:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CY7PEPF000000EA.mail.protection.outlook.com (10.167.247.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 01:27:51 +0000
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:46 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 17:27:45 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH v3 3/3] dt-bindings: trivial-devices: add maxim,max20754 compatible
Date: Tue, 1 Dec 2026 17:27:44 -0800
Message-ID: <20261202012744.2802478-4-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261202012744.2802478-1-dghosh@juniper.net>
References: <20261202012744.2802478-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EA:EE_|DS4PR05MB041924:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e2a04de-c8fd-4c50-171d-08df50137b51
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|7416014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	T4cF6M4BA34EcTuMHgxzRTRCJU+3U8Nv84b5ex0B949/4yFBxNNXJWudvTBiazQsEoiA9xJgYvlOO4Bjw+yBmftQL7anbfSaEfECYcpt5WsSF5T6gYU7Q5yu080THVP89B2f56SC+S9glWm71362CqTBa/y0hb3nncqfKMbl+DUMamgl0tnXvyfSIo3X9NZfHxYYDy7j+wCnPyaXe9RGYsCz7LBLVQUgRQa/MiaWsuqrQ1NNbO0GojntH+kyV0Reqry6wIovCFcbksgsiHG44gkF1IzHgOdoMPcQUSXjk9j/FFH2LrWWhw0R/Bnm5XabfnHchxi8bxRjr2Wd418K9x8gqkzhjayrwmGeQLGbBSb23LEubzH5vOSzxA/ubKhb7Y+cmuQUyIit1CczcZTD9EOLZDZwY7RZt2qbo+vsIpV9OGKdpUupiYytJtySTF3awy4471Qxn+D8irxwEvpLV2xpXlGeW3yoV6EO46i1U0lrunWHNaAXuU0MG61dU51niuEEVAWBO+zMeKlflDuMCpfM+nL0vaXA97xqxpMYrZd3iU+HDh8/3ygrZJLcIJIvkJnYhDRAouOe7BgYrqkRMf79xZahObrXAZF2dqOjMZtWQQEANnE5AhgFP4tikwrldnK6qZUPpa9gEGCF5jWGCqaQnM0NCzGQud+L9nyb7yT14vDf37qABAGIkAAJCq67PNidUTahS2Ra7XFCBR7b9w==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MmxSPe4JjFGby4sRmgcUcgyg7rJ/Iwi0yyBT19JC7eEj7fj7wcAW2EK189N85hee+IFHt/5370TuX/kMRwZ5dqToZpFm4aTgwZhmOITbAT8GBdhqGkLeY73TyELB+rti/WWvXhNu7sXWp+cnw3FHBAEpMNrcgG2rdgXEdrtxS2EHaucISu4d/eJwfTRZezah3F2VrzeW4zH6zT3noKfdSL/NDpRGfPpkOMFNuiz59azB3GbhsqriIL54HO1CcLtxc6GW0ZP0rHxWqUK/5l5WlTDC0jy3gHgUmFlmt51OQsnNKSEmmSvqVsGNyhq+u1rE9cIFqTeVPcYtxS13fsCqqFIRroFn3WCSf5Ps4CyZhzPLlKadaYJfyosBqg+ACb1UEImnAtSVgraXrWe3QGHgiL0gKFf7q8YYI81XjYQxiKDhj/+T2P7+4zhRmZdyM1Us
X-Exchange-RoutingPolicyChecked:
	YF61/kJu/bMO+TWHaSZskeHjANvzjllZv40DWU8iWdBV4PcttdFjwi0VxZomN45fbglO3MjyGjOsmcHLPGaQ+MViyKYna1KyeGq+nW8zrMRj8O+Z3aEQLpFrA32pBJnhgWho1hnbPxv5a036daTYGeeW3D+/4NLGUfT8mfKtbtjykENsQB3ti1yVJ/ZgRU7yvWTfOCtnnHRd/SRp5uL0o0eZmPJxBnJXoRaNksJIcLrnen/PRihddr4Bxc3upy4+/ogYfZr6c/uNq7e8QmMsH5OqIH20eT0dix/IPrOyafsX18+pGw4ZeOkILfxwRujhJmOkqTvpNA6sg/TquGk8Ig==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:27:51.2813
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e2a04de-c8fd-4c50-171d-08df50137b51
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000EA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR05MB041924
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX4zKf8mqCozPx
 a4Q1X9bTgpQdqkjkeUc/Kd0FAE/4QhUTqGl3R+CFW2LSSErB80RfGjDhA5hL7bpHgsRpAv1EIuG
 6sbEm0rWQsaMPHAwLd+gUFmPUWxvjp78/6qMeV4XDvUHEStvAuygU5DsFRbw7jAg6g0yhZcw/oQ
 rJaoCm06CFHS92jZrx4Q1R6qi5KBZJVbI8i064oHwmERJ9QR8DNyWxYnTRdAx68cuqMwGxynyct
 GjBisw1KvmLrESDuf+MDjHCj+ODoyeiimZ5pbnpuX399HlCbAUSZNjAG6i50hwE+PR4G0yMlR4c
 P1gT1qhyuPliFcoNt3MVdofgzaVFQmk6PR26iY9aGgiAJefM7f0/wbjG9FUcqA52o8uOdxJDPLW
 oSiN+yJ8+f6y2oi5rdtDN6QkSnaimEDgNqBNICudL0CdToDladI/ThRmXv4kJ/KCLh4Z3Iwi4uT
 U1izyOsXLBZIgrEPxuA==
X-Authority-Analysis: v=2.4 cv=PKaaavqC c=1 sm=1 tr=0 ts=6b0f741c cx=c_pps
 a=QQ0Rro+ZityDt3mHPSrFtQ==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=g3u0LPWLDYfGfufhFw6-:22 a=MvuuwTCpAAAA:8 a=CbD2gyqqR853AcFyMGIA:9
X-Proofpoint-GUID: 7_eLd2RX4uNA3GFQ_RCcExTOHEoXZZEF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX2MHJ0MGRUkyu
 jZXX14/3OBumdZzemmK0LHREjTcjmTNjsIErO8HT/C7J5KeMC3dgnNfm3Y5hyufDM5XuOAF5u6y
 ABpoCUdlDA1849HOmZ8pjZ5a4sO+Rv8=
X-Proofpoint-ORIG-GUID: umJUjeMo2z97e8xcLLxzRe8WWxDlb0__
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

Add maxim,max20754 compatible to documentation.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v3:
- no changes to this patch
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

