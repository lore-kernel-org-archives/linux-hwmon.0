Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859128;
	b=OpqgQ0Q6Xgycb24EZlo9jU2QryPKXp+bAtJvqUYFgTaoJ5lkFobPq3ezlMA/5vJRjcUd
	 aN6JsKCbko++v0J7Rr+HzDSYyuR/J9kczj434FFgN07aqND/5+/3gW9VG853K97P//kUd
	 JMHLDzEHBGx23PthnJ/JJeK90ypEEQTGKvwbiw7Bgprikd13qP86UC36B54gj/NScqcVV
	 5QZ1E8/J+jpoMHvtMZpMryukYK/flW2kLKiiBWQAI8j0f28Q+pAwcWrF2NbV0ev8kX6xP
	 1N2ZXS53NG/L1RDiOy+W+FnKvFFY85xBSJI0LEhug1TbDB6CtIVV51B6uiAZoryvdcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859128;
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=k3IpFeCQr3UTez7BbILbonmg1mi/oWDNnEbCZB/ILM4=;
	b=fIfJiS5rpzCUMBZtZ6Rs3gdODIOacxos9nKM0mxJGWSs06xY1+VrG+7+dKoWklum9D9R
	 5WRI5zXxC0XU31JjAoX+U3BWuXYA7LKH1Gr258lVZhMBqYNlYyNKjVM4JIR8GjYuMqghP
	 jan8/IGNvRL1OI8Q6Y3IF8kfzneHHxb+upXZh21za3sYPgUFVlmtDwFV3BTPsnSw3wR5S
	 dcIBp2t8GjiK7hpiqt/J1+DXjIPSPpvA+BtGexwawQ7LIH2iyw3wntR7f10cF3npxsLqu
	 5T1E49K2H9/sgFyeEJpZLz26vjtdNGPbRI8ornP0gyEfXi5+38J1/afGTBXlWbwCYhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=IPHqiFct;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=PKtNEstw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE071606A334;
	Wed,  9 Dec 2026 23:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE071606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=IPHqiFct;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=PKtNEstw
Received: from pps.filterd (m0148664.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LrDip3870463;
	Wed, 9 Dec 2026 23:31:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=k3IpFeCQr3UTez7BbI
	Lbonmg1mi/oWDNnEbCZB/ILM4=; b=IPHqiFct+7nz7nT77HdrgbdWt7x9O93TcZ
	R7o0VlnuhJYXHAPze0jPsojvZ38BrvkmWudDtUGx3O+kTN8xqMEkZJNh6oIkZf2R
	oz79963DO76xl3uOoWZb1sMmedhvdFVAbj9mS+8kzR5MFSBs8031ZA4m8STAkkQL
	5gQGQrXkjU6f0HW14O75dwBKmfnkb+DhqHlOekFmYdM9cXFMMrrcvdOz//pWhsha
	KY27TrV5W3tqac4oFVOHtr9fses0s1nY9V6ZltwRrd+SQPygr1WenB2ySg0+RVon
	hupaqKoDrkJTJ9YGP4gLDBwH4IMHMBGql6dKVne5B7GijUuH3Giw==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jfawb5cvj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 23:31:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bw9dkL9pas4MR1IFrGSraiOmJpi7ZKdmh1EY8owxVNo1POe+CmKqr+WZNS7/krGJo4c7cIwOjFzptUY4WIExHoHouugogctmgXgj3601uFrBlcIV75UaIK3Vi6RwAMzKIPbGfDGViKrExTyxr9MuThPL9YN3o2HABhl7wQbkCC1UTCh/2xqIbU2KCFdDQ2LXCUV7AFjtLHfU4Xm8LZZrY4SEW0Rplz/mZiUAYhnATZJuCvjAgJwsMAPPXaPYxugtogShSjenHnrP4SohBUnAzM/ijHlTkTYGINkNrm+5/NQ8xhHAjww3UbWKZlsRkuLsTMaV8NoY87NsWX/61eK+Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=k3IpFeCQr3UTez7BbILbonmg1mi/oWDNnEbCZB/ILM4=;
 b=jQYMlsF8MRz/gpF8t8SpkmySgBO/W7RApogKmlYohb8NXR+0a1jqpSAwVgZYn5HsTeUxaBUg3ik55UNoald059RcWFzw/DVqUPdwt6LjQ9bEB817gGuVGA7hZquuxdfoQyxn0t9abqLDYjDbLX1KZxshcDjtAX4KdF5zKKwYkGAOL12sBGt7bMcCcjsPXpHWtI4qZqctw7ouATaeeiQTL8Sdl+BrPhgYP7PSycp2V9qpbiRVdZz6k5HLfmsrAb1W+xNf9fOw81a0x+8XxVb5ELT1jQ0GMlCPpA954V0rCyQiTbEdSIITMn+p45QDX5R1uwG86tmPUCeca/SZYN8Pnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k3IpFeCQr3UTez7BbILbonmg1mi/oWDNnEbCZB/ILM4=;
 b=PKtNEstwUOK7i3tqp4WPQ73lkN3LT12MAZC5NB8e8x1b7tgCiMY9kW9GHeSpExglVADjtaZxX+0JrxxUeLXAvW+iw1oknHEEOffWudFFBbQird+1Ytmzzd4190vEfUdHL/aA4oLWkrFUG16Hrkt/mXQulXAKLDUwKRAgrWx3l0ELI5yq76q0ofj6KlzoXXKZpinRIJO1LJpkBLciXpLz4rBmvwajZl/tu3M1JGtucwObvV+gghnbBzNWCs1UQ2mniZt5nHnkNiH3rnEfZsfh9EugH1TjFq2OwK6/yQcs6bB6xg/FAoEc8ec9IRY6MY5+AQy9UoJtvpRYw/rlshwhhQ==
Received: from PH7PR17CA0063.namprd17.prod.outlook.com (2603:10b6:510:325::27)
 by DS0PR05MB11257.namprd05.prod.outlook.com (2603:10b6:8:28e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 23:31:13 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2603:10b6:510:325:cafe::6b) by PH7PR17CA0063.outlook.office365.com
 (2603:10b6:510:325::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 23:31:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 23:31:12 +0000
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 15:31:08 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 15:31:08 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Wed, 9 Dec 2026 15:31:08 -0800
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
Subject: [PATCH 0/2] hwmon: Add support for pmbus mpq8645 device
Date: Wed, 9 Dec 2026 15:30:11 -0800
Message-ID: <20261209233013.3461244-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|DS0PR05MB11257:EE_
X-MS-Office365-Filtering-Correlation-Id: 35626d37-a3dd-4d43-6bdb-08df564c8318
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|10067099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	WTymBQx3v3h9jnR5Z9KAxVuRxD1roB4LThfQrABHpF0KargaMe3E77NjUCG0Xt88zEtuagbpTD7RVFkP9zU43CYo8lWbVD1CyRdXf/E/4FGrhZbClSZd9Hyf972U2IK76qV3K1aema9E3HH+oLnYgIgwUOnE0RTFPmHywObI9MNLAB2GQ3P6dtjw9fcZKiC+wCmlA8h/EzpemZtEfJ4G1LXZs4jgUF1Np60XDkJ5DS+kOvNLgXdq9QCR8/974X5ZGBD05dtMgkCt/f68963LQdiGJS+mHIXS61WrMFqW/78fE3PF7XiyyvW36fJ0cTyUPBwwl3GHNDDaZqV7ldUrc8D+P/sZnps4ll/ss8BcdgtWtqHJez1SmJCxOxgFZo76jFsOh51K0zblNKcpwHfUfYLbsz0npaBcQJ/sYQeqnrhPERWIKGOlMgaKFgySlo/IGsRdn2XYi9BbGDyv5FAdG9HIEJgDF/GGS5r+XuQ2wWek8Il2KKR/AcpmnlarJSSk2CmN0OTLnCW3HpnWHx2qmHuF6QGXSbIvGS2Va30n5xgJNQAdNdUNYHHR8VZwpvSUJ6gGwCY1/g7aOXAc2etD5IdDBRH9U2w+76ZfODQXLuNDrfjpsF58velBTkTMoBuJ72Vewmw0vkW303flk9NtGQ==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+yxEQaz4ZWPQ12ADN6Fv14M/En0fQB72zAMhl6fiYUf24AzALOB/UqiA4soujBPF6PIsDbgV1EPWNQ3txH8X3xdmyw4nXXcWK/JjV76CI1fToxrl6mr2rqDI9Wwm5y/G8EvenRgsOj4E5v/6CiDPcOUdNJnFHVUIgivo9t4P/amkCpFHlh+HrqS7S22hsYbH1AamdDI+wCczhcVFRxRYbr2wfVso1bFggfctVLIyA2aKrj982kbOimVbL87ctov3v/lwcrQHf15IW+hlOgU29DxTifHqHj52xE30SAYOF5w9gkDxxqtkhwyMqGPRe7nzerGJOz/UASZ2tw7JKxpXpG++YTwE2848MmK905PWvM2JfXoyaVARpqu3xmryqAOi47gQs4M27yNyYTf9LbOx4Ao1H3aYv3W6tA+xIgLEI6FChFfvtmTmmQJp3kW9iOdD
X-Exchange-RoutingPolicyChecked:
	O50VfXuPUT4KpWJfkfuBq1dtJY9RX/5aA+nYBe2cGgtcjt7tidzEbzlFxfeg5ajToUM5hj7jIgx95418QIQcZJJ4uUgzyR/v/UWDtIjKrztAn8BzMqKzh4op1MTbW1sR77zyrcKKnrED//1KSfL/H7bAT4Oeu/nmPCblv2bTqyKkhppcSs5McNTxThjaYeTxq58ZbWaKDOU9AdARsLdhnnHvE82/HsoahBjobndUuLkPMuIuJ0MmAN2l4GTWNF4lU5adLGxNfvWT4+WYH2O4e+edysgnN19gYTNcha79cE+YotSEzUwBqvCJctxeZlYzljB9Cv96N2FDZAkVFgg9SA==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:31:12.6223
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35626d37-a3dd-4d43-6bdb-08df564c8318
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR05MB11257
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfX9YjcIDaQ0P9j
 Hi2tkAIX/DO2wdjV4c8+srxjDIntcnQN94ZhmpobAOlBWItJ/rLFxwiAHnWctFzbvTyzP79KfOL
 QvNINbTQmpZw4bz2f7rG0GW3/VWmw2I=
X-Proofpoint-GUID: 6-wfSuyZn--3D5DS9fHh_7wRFB8Z1h4Z
X-Authority-Analysis: v=2.4 cv=SZRi5fRu c=1 sm=1 tr=0 ts=6b19e4c7 cx=c_pps
 a=Pvk2fBMKoGc+EtVHRePnOw==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=NCWKwCw8Xy9Og0ibBRsL:22 a=oOyOvuMWAAAA:8 a=MvuuwTCpAAAA:8
 a=l4vcwWV4_aonDr0aqowA:9 a=G8TaXjCCXnGpTNG3tzU6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfXxUc+9RD2M14i
 AsgHj3CKlRMtuiZ9qx5BdauYANF6tAzcifxLypoJp+vPMv/q6Q1sBXOY5jyk/1McqdPYKIXrCTM
 XTRsRc9B81yfUmdMnynHzsB49wIbuaEcwDyeY7u5blgP4/n9vrC/Z4DY7tZiGQrfFPRAS+dgvyg
 BXcO8Pluw0PQH3C1MptwePRhWNQmG8SjS1AAi2aWbCa53q+DcTYnCQo35RYrwxseeHjUdon71o7
 8vnWozZc8t+kGp/H46jEeI/0owWTv5R5I7ixV5w23GmTtt7BCmhiuEFL3qOfaPWdZSEIud/80Kc
 NKfOBgjUgmIT1vg4KrU5G1Kj+xS/OKENKFG28R5NsZukhP+4B138cnEEkYUJ26+GUoMWRiH8m6X
 wNUAGpM4IiJi+n0R4poE4vMOy28WUCdqyotfqdMzEJgpM9fdrmGCWzmyFLvXYvGgbz2i/UVEPwE
 MRXU4ZNXMAazNKL7HBg==
X-Proofpoint-ORIG-GUID: aomvrIx2tVKDCmn2oA6v6at3hwJuLWdN
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 clxscore=1011 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 priorityscore=1501 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090089

From: Debjit Ghosh <debjit.ghosh@hpe.com>

This series add support for MPS mpq8645 device supporting upto 30A
output current per phase. The 'P' variant is PMBus (1.3) complaint.
The datasheet can be found here:

https://www.monolithicpower.com/en/documentview/productdocument/index/version/2/document_type/Datasheet/lang/en/sku/MPQ8645P/document_id/4944

Debjit Ghosh (2):
  hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device
  dt-bindings: hwmon: Add mps,mpq8645p compatible

 .../devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml       | 2 ++
 Documentation/hwmon/mpq8785.rst                            | 7 +++++++
 drivers/hwmon/pmbus/Kconfig                                | 5 +++--
 drivers/hwmon/pmbus/mpq8785.c                              | 6 +++++-
 4 files changed, 17 insertions(+), 3 deletions(-)

-- 
2.25.1

