Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193126;
	b=z7SXRgDLTLXn8g2BUqyLiNdtutwUZejmKJhAzpBCQxvAchBxk/X/uck//JQAf4LUZYJM
	 1evGXaMA1qLFQjKd36dfyJCEYfhS9001Tq5b5MXudkE9UcfUru9jsETJoBkCj0FHqLhNS
	 p/ozZASCue6pmgU42LYqdgCkX+yNSgvQVoHdD9NCgm+k6b1jRLYnhl8zRdJ2JZRrtaFTT
	 A2lpZtbgO07SJgAxOakVMCuy45I8uMYNypnlr+uOPUbbuqu2kpM9iXmZPH295np+eVLzC
	 234dgHmAxggoaqPuGpliBwGpEsO77tyEOixtFfYzR4JSd8bmOoQHR0eag2ft2IPNt2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193126;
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
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=f4ZspJSIeG1BqZDH2hMCHiBDgakwZMU3578taquz+bQ=;
	b=3Gq/PtSWqdJ4nzSlyQZ7TFvZp/vrmPj3BZLVcx1zw5z9RtY2mQADupK0rtqeYElVqRwj
	 eGtEra4XksIEPzQVLx+WBtAhryPBWM6v8NOGyHHDmJDV7XBswGc53642fIdVtoGVMgW4R
	 uTHvKqSC72Trsg9lnqIg734asLOUPvZBV0D0SIx4HZj15eQMdrSvznAKaovE6VgCzONkf
	 sGvBBMFbOGZSz56ELCmU6uz5k2nlWQbclhaco/xFUZFU+eJ+T5lB6QI7jRec9dJL8jvGq
	 YOcY25ymJ6KuSTs+QJdT0HcRYm959NIbzJqIoEDKFPd05W9MnKn2cT2oLMhjNfYcI1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=Snhdqo8e;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=ZnP6tvj0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB2A606A327;
	Sun, 13 Dec 2026 20:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB2A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=Snhdqo8e;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=ZnP6tvj0
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDJWG451425483;
	Sun, 13 Dec 2026 20:18:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=f4ZspJSIeG1BqZDH2hMCHiBDgakwZMU3578taquz+bQ=; b=Snhdqo8eQgbf
	YRICK05hxu1UhF+1flXJFPQkuckRErtsifCNqqDx9DQe+KJfBGoI3Orc98iR/tEL
	ZYny7gT5rMCkaWhfhaly3UXTSlCvl8Rj9eh6XsprxSgFlxlAP7f3IOUtp7NSeCcd
	fCxX0Bjwvg9Z0i3Lj787XRSE9uc8eWurMtktOoHxwmSI7YVHkv+E9Zfeu+4Jz9sr
	ScVi1fS+4vW4yX+bRcP8vuJW7VqY6JP0IbTqj9nVBQBtipxysYKkhrI5dToh/jkC
	uPnCbQ14gJfr2aigJ2QGxNk6Uew0MGHQTF5EylnHXaDFvTezGck+q0RCzN8Jaij2
	vggVu0BRmg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012053.outbound.protection.outlook.com [40.107.200.53])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jhkx6dju0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 20:18:17 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BzVswLDHZqVNMYk6L5hgNrbJXJMS1Mux4a+lCBT2ZQ7Rxle0dVoltYE7r6vmbvCUF7uXEK7xE/nUA67ZRSg5b1IuQ/iLNgUB8nlF/9pDQ9MqbsD5OH3FjKMqfBDogFG+8krb1EhtW6shFDd+ufeDBAGIEtMYfgybrr0jK+sVfLn3ny4CDE84lCeFlDRvU/modAKqEs55m1n8njztGGXrxeWd0BzTYHQCZHVBK30FfKGR9bRyx959gsijOUbyn2FEXA+uf2eP0UH+50R9ItJMpxlrt9cLpuDjPXgiFam3FIbEIO/azWrfXp6Mirn9TkQVJK4FGxG00smrTkEVl+ksVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=f4ZspJSIeG1BqZDH2hMCHiBDgakwZMU3578taquz+bQ=;
 b=WMfNzpL0NjfukU+C3A7guuh9ccyzEan0B+E0Xty7eimYtPBLpErTqEzqA3JWNTKEzD66aAxBROAusS1ak47DZeXmM1rWN541QebjsSQY/0HmNVq/PB9MaEIpbTHHS9E14rt2LXNMj8dN86W19R2QjuSuO2G6z/tj1wyICBJ7uAJRJmaNezwyGXwAuotGDIlylEsxBIyqZl642b2e4lIysiinxZfdxU3QCIkQczusJXUma75qIXExnMy6xcKeunCWabBhOW/M/WPrEwEVorKwICq/e0hoqdEIdNdUyO7O4IHoq+Lb+lzRuiw46wnCB+C4FxghpTKlGR5Hlixpy1BD7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f4ZspJSIeG1BqZDH2hMCHiBDgakwZMU3578taquz+bQ=;
 b=ZnP6tvj0HU//h1V9nVBA6EIpRglJLJ1XmlerAt5erJNDP5KJrMTdgw/PhKpXVX/0Ug59z1pEy2ed7cANM2ujxaff9Jd5IidDOWqYGibHRltCNUujm6lsmFImFx+PlGOcFt31Xm1i1lEvZQsq3FDabmkhi76Gg0GxKJ3NxMhjAocY5cScNVj7jv5/DWUmdvEB9Ga1Ftw+oIdvGIaTujAu9obXtlvhaqZdzVsWvP8d3IGF2hEnKfNHpoNFC5Goi062bBCYgctzPnnNJ8Wqjbo2Pmtzl4jUQyOzx0RnZ81+aY+uVBkLbdlexKeAF7UtgTU05Ojwwwi0BZZS9eXpk9fYZw==
Received: from CH0P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::6) by
 SJ0PR05MB7804.namprd05.prod.outlook.com (2603:10b6:a03:2e8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 20:18:13 +0000
Received: from DM3PEPF000265B1.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::64) by CH0P220CA0008.outlook.office365.com
 (2603:10b6:610:ef::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Sun, 13
 Dec 2026 20:18:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 DM3PEPF000265B1.mail.protection.outlook.com (10.167.23.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 20:18:00 +0000
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 12:17:59 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 12:17:59 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Charles
 Hsu <ythsu0511@gmail.com>, <linux-hwmon@vger.kernel.org>
CC: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <linux-doc@vger.kernel.org>,
        <devicetree@vger.kernel.org>, Debjit Ghosh
	<debjit.ghosh@hpe.com>
Subject: [PATCH v3 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device
Date: Sun, 13 Dec 2026 12:17:46 -0800
Message-ID: <20261213201746.4057929-3-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261213201746.4057929-1-dghosh@juniper.net>
References: <20261213201746.4057929-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B1:EE_|SJ0PR05MB7804:EE_
X-MS-Office365-Filtering-Correlation-Id: d8c59664-efb1-438f-2fb3-08df59562f3e
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sU3BJeZ8uuM+oe9dtebYd/nx2cGTMYMs34mz9tpqEPHolPbj+hQkoNgNkgeAFlkWx2Xk/NxWH10JNQbq74tftveACmtpngL/m5m46RiXZIcEifWuHQR29uwJ0Y3nXttRgkRuYlVocz5dNVdTtsq3McJ0rqD2MsdOWGFQ95oRwNEWA2iiUDW96UFaLDIvpdV9KPBydIeNJTaDDPYvFUysKNKQmDrCZ+0o8LZuISjdfKJmiNjqEwvZuK7RI8eaCsi/p/zXCRthbv6+CjNv/PjTl7heRnAqDbkjVQozEB9V/r1q8iBv8KDSxwh17CzbcJxKG9ADwzwHbYZ3qDeJ0w+rEYDv4nB9t45+T3Xwx2d+sB6Uhw9zKwXQ9UN66qEzN/AQvnXuBnUDPTEy1IXshHs2d7vDtBGg9uiEUj6+XKuOasvuzvnisaSfH2xU4REPevWOAEwtXzm4u+9U+NV50nhUXcSbNLpRfxK34CiDSpeAagBKNVEyUZCSuWpSWYwBYqnq7t/P2OIw9sPBg/M4WAW+KkNdMcfNvnbKUKgQ5jZUDkry232IdenHlCbuHrlhSwhaPjWvsB6ZYZb739x15JHg8/9AHl4U69Zp/eUAdVXDf1ydCPJUBIN5C3U55EXELpoV/EU6W/FmXB+XUi6r/zQ4Ezku8ZudjPSSPPm00jItE144rb6tMYpQSvDNXl8f1B4FWisB69ts5bT9oGzgMI5Nmg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vkHrPoEfivGJUHbY3/47KcNetQMkND+E1czHahOrCvTuq1mvbsMdhKn9FxDYV5rPNGqvLwq/k7Q/tYljR9AXpepLhQrFeqR9a3jdaS0NecaPNSUB12eSNWcX6MFA/hJ7cs67N/85JwFOCpAwTdG+KWY38val0BAoS1xdy7ytfJtEAv4t9ihTeQMy4rRCFOds1UATq/sVqBHpjONlaiEO5V9wRSdgvBIMVZY3g1OzYubY7H6f9woBCx7WRFxkCopdOxNGmf37zWTe8udyTYrW7cW82afaqSeMuGUPcGtsqdErynihdYxn24Hi+pXWm48K5rM9Pwy8Ir6BKOD67O+sKsvlbC6Yng67GY6RsvXuUUmTRV4VfyVju73LxkbmT9mZlZfXKAepk27drtQNdPO67LXqA4xzs2/L05apE1DqOdbUo9cNhrVWkUXU9HUio2o4
X-Exchange-RoutingPolicyChecked:
	HpVQMhhbntYHWG9AlzVj49KKqMPSr0WcT4oDf5XLiujUg6pcIVlEnfsaAJh+XfQgb+BRY880QT247cxr+Lgj7MEaGheC9oRTUWwyKaNEeto26VUUbEQ6FGGjy4jaQN7t4fHsCtPBR9mRrRa6/PILsfkLKgSJN1hhwXwpCR3ogCua51xuTtJSD8/2Sr6EhSUoY3TR6mmwfH3ekYFsFD32LpHb/qrYbRo1bczXuRrUac2oGg1pmlqiU/lNlm2EDRuGulzxBxlUaB+PlFa8Nz9tVF3EtkVKwPdoNqPG8cWkp8coqjDDgkJovJHuQ388vrawitTzFu9kIbNnVnINfSxOnQ==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:18:00.3670
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8c59664-efb1-438f-2fb3-08df59562f3e
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR05MB7804
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: rQXL3Y39jIJPGSA15F9jDOpFwnomjflM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3OSBTYWx0ZWRfX99TYZO64dyBW
 55lOEh4lapb3aG5t7qNqJc8TCDlWobZfYmgK7TJTW/8bYatfG1yRyn5tcpLlGB8eJ1K+jK21vBI
 ephdqK6h+uvAYDUHnxvyfFY+zckiyuxYB1E0MG+ySrvt4xNe4QMJfoNeZx7wMec4j9DGOdYoJSc
 gp4vMwuDM1J4SdevI2UmLXLySioOpjzH5AAB70b+TL8OnLI8zPdz66VioWXSsVb7NHC5/P1q0iX
 os72dNKoGCutU1Y9MGw5op4l8/CqsnU04uDNJ902SrIWQNc+y9b4uwkHdKBat8VDqrq2fG0xwZA
 1xcmcjryS7Q+pP9gWmI8Q+IQ/Jb0b0AsX2fNb/Ay+6MprFRSrYNZjSq2PWeCuiUDYrFO9xHKN5p
 gG+xEO+WroJ425dh+FY9tMwgIFy2aex0+TiUzFTOseEM3r7j8ydhbNk2kkJXPyj2B605yYDzRBK
 QO6cLxHKHWEmByfdjfg==
X-Proofpoint-ORIG-GUID: 1K7m89JYYpdHMNzQ_XiRwYa1KjahGlqX
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1efd8a cx=c_pps
 a=EGpQrqTzv4Kwq1gVXkqNKQ==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=MvuuwTCpAAAA:8 a=MTp5rKlkrcmFNEt5L7wA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3OSBTYWx0ZWRfXw8Fs/DwXw4Ry
 euaL9Rfotg8bEMnan6U8RjpBSeHORliFbuZmD4Dj4HUX3YzXt4dyuM+vSMS0WD3YrkOUBS7qbEi
 R/b5c3H8tKB3xjGkk/pzWPZhuCQ3S6s=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 clxscore=1015 phishscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130079

From: Debjit Ghosh <debjit.ghosh@hpe.com>

MPS MPQ8645 is a fully integrated, high-frequency, synchronous buck
converter and offers a very compact solution that achieves up to 30A of
output current per phase. The 'P' variant is PMBus (1.3) complaint.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v3:
- no change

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

