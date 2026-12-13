Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193126;
	b=jwdNeapgoWek3j8qmkGgA0EnG6BA8d9JY3tuOOVgF9LS9aIGXqlSJji07Dm8stMTcVvF
	 TStdpPOZ0y88UkkIjeYgxERIsOQ9RzzuYTL2yML51tj3mJ9QtBbNGvpB5WL9lsMQh+/sQ
	 u5MxV+9P1rqzxKOChehe/HZE3DLNYQB6qSoqyiAPlJ+hAGrnMbv5uxqe22r8BsK5mhJYW
	 FsttIBDKLO84txKOnm+XolyKjE5R6c2MZbhDmJ7d5F8Fc92N4L1qfjCKz6HG6V4oOdC5b
	 jBXXdkV3o/HFv5gxqJOYlwW86Y2n1XGbG/FNPw0gUbd5W5iGv1t5kIaTHYEVMd7EStg==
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
	bh=C67sa/FQfbVgZ0xBTSFrnfe7cDVVOAL12MnBsQe+eZM=;
	b=L0Q/7xjvUZe2G8Ewn4dyK14FGgQ9TugQiSADkz5Ymb45c19Q6c4fBkCVwmpdPTvps/5z
	 L83sIwPrcxzIBV/gI8F0u0MiZsyC/Q4ezIG5tpbhn3afIcF2iQJdQFG4OdwM7GnhE3Sxs
	 guMJ9/0T4fO0OgMgA8ABFdDpRt97clxIshRGa1a45a75jbEbROQw4L0uLRxSADUrGAKxH
	 73CtKUVxpX89lHyQZm1wfiMG4UnhDBPlLuCgm+ZRBgbuwoCWIP2DAwRWcycwh4difk0hD
	 90uupXc+Vib+0iStx/oRLWtgn/tosagPhkN4rkdpEofhsbF8nZkH5a+gXO83awxsqUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b="CXrRD/cr";
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=ApO7TOXr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA60606A31D;
	Sun, 13 Dec 2026 20:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=CXrRD/cr;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=ApO7TOXr
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDBWCEN372459;
	Sun, 13 Dec 2026 20:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=C67sa/FQfbVgZ0xBTSFrnfe7cDVVOAL12MnBsQe+eZM=; b=CXrRD/crl/Ul
	zUFSU8IbL0yAZQUIeCcMhXPY5ujmVMp9Kj6TjxAbx/uZ1hCTHI8gSfNWOGcV+6k7
	d0XaYmB1pYKPhvmpPf2aGeVTrkTEkY2KYvR9w9qoGJEb9cK+/fvWJibaSqacF9+S
	LRYDUMBzcBLeCwyYSrvAX+1kwp9gIZawUcbNWKKQ/qXBIRuicVCS/iQNHc52Zzq0
	+lo4QaXRbgPybWOvGajvCdmU3QZPYBV1n4t6EIa+Y3LkuhByMYo/eLhmyiHQFPgM
	wrUuEdU62+MuWcl7bOS04T9b3HHu1NYE7khjislFks44PfzPxA3pUYt99cpHoVPA
	AARN3pwbRw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010001.outbound.protection.outlook.com [52.101.56.1])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jhkx6djsx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 20:18:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uUb/JFPuO2QUK+2MzDunrSzy4DOdwjIc4iCe5VomzRUlshyGk9VN3HIe3T5FZ48urX770ubN+byEwiEaeLsSsOCtteRFv/hKQbrzREGuf1ORcJ294lAUXjddtYQA0Te/Z8zXC/dI3ZB8LknyMIY81Hs4n9n+Nz2WLfRnD3fcBTK0vFJdsvRHOyuJv9UywLifNhzbruJLM5eGwqF5tlQlq9vjDjgHJ1/JaqK2ICM0xNZ9QLspgCUS6I9Fkgm7PjglAQARwT8lE7usZGVDtAH5CY8uyaJvSnecD7++EHsDi8TbUcvNQ6FMFIDsjHEtzLPNEC0jYDy6vzeK/msH92rLoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=C67sa/FQfbVgZ0xBTSFrnfe7cDVVOAL12MnBsQe+eZM=;
 b=ttwUKrvsGHgkJYXkFu/QpxlUHlsdYd68con+uuMgdOH8BQ823Iev6UK/j12oiVQTFOqnskm4z3Y/IxNyA2TBeLHwz+SyEvaCgz0OITSvUwrRxNUjp90vd1l8hzOS4jN5nVAW/4wlRFvKVMoA+HvkaD/OKNKZDhCQ9Z8Xrz9xkBn4qi+Gl1WtGhxgeM/B4X9gIpFcI/BVzy1KpRSxrSrGBXO7vFhQZ0hUIRUfoMobi71F/mLJqQZraTIkAXgw7aDSEeMwGjXkWS8h5xhp07US08r0yeU/PSIh7s5bvS53FPVR6FckUlymHx0YVhzQRSDToMk8/DkfLZTpsOQNxe2RsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C67sa/FQfbVgZ0xBTSFrnfe7cDVVOAL12MnBsQe+eZM=;
 b=ApO7TOXrVGbqxgwDo5HRDacfagb7SQRIQevrRjmyzNyZGucx9AHstZBcQtG9riN67EbtGud8PZjwVMXUTttCrD+D96dZNN7hgfgCThzjUEvE6gZJS1s7KOBD6G0ETNFtEGHlORZ9JQxlFFlil9LRUo0PXe0YlggjypP1owt+oFwHTJsZtXQ9rLRUwCNqOXs3Srj/MV/QbUXwB5IDFmwRPI/PmY1wq+2U4Sw4vJr2b4cSFmCntynxIfguxVFCqhhUhIagsBGOWGjnVhXnbrZd5UxaZ50f14Xn4nA0PxrMgG4o1hVeGUzh97wOyFWIL4fFbER91e8X/zpr/eEN07xEow==
Received: from CH0P220CA0027.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::21)
 by BY3PR05MB8274.namprd05.prod.outlook.com (2603:10b6:a03:3b5::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 13 Dec
 2026 20:17:58 +0000
Received: from DM3PEPF000265B1.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::a3) by CH0P220CA0027.outlook.office365.com
 (2603:10b6:610:ef::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Sun, 13
 Dec 2026 20:17:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 DM3PEPF000265B1.mail.protection.outlook.com (10.167.23.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 20:17:58 +0000
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 12:17:57 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 12:17:57 -0800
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
Subject: [PATCH v3 1/2] dt-bindings: hwmon: pmbus: Add mps,mpq8645p compatible
Date: Sun, 13 Dec 2026 12:17:45 -0800
Message-ID: <20261213201746.4057929-2-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B1:EE_|BY3PR05MB8274:EE_
X-MS-Office365-Filtering-Correlation-Id: 9976b62a-10eb-43c9-7713-08df59562df3
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|36860700016|82310400026|10067099003|3023799007|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	krcKiLwwO+JGyHogi8Avfr6aXpnLCmB9oboCaXtVKl4b7VLWIIo52Ch5rXbmAe5huzQhpglh/KOo4JK2tatDZawSrhuFZ6wP6f3Xny4cn92smz8xlAOLTCy+nqGSzChJiqXlwH+WBS7FHdCunvEWkpO1prInVFpDIrowAzCe5lHqjvNQXg1cD/VJNx7UyBshjQ8b+w/SNSZMSQA4OhQJc9wng/MmumkSdDhc7/2CqCvJozq+9WvIH/epp8DRDR2oFkCb4JRmYPbxkMMOVUtbsAUDssgFju7Zf4x9AHOowGD/b7cF1hQdmIXaPW+lmSZkSUJqN04NGJqLyx+C3PhVDXF/3jUCkouCLLMoBwl/eJXPEL95+/9Rm6oQQa+rqQbG6di+MhVqhleA4wqtOIRw3x2iL4rlMPR2IkTv3Kd1Droc2mUO3MkMxVRP4cS3+VC0rWaFtctUGDAQD+MG4JrpM5q21CIk9+GrtGRTcfBxtor38ZrZqAPNiBvVoJRJCSLTt2MCqADT3QaUPAByzyQ45YehBS7NKRircmncTMkRbeVX7ZrY2TkFmKZvti2UGtVZEH1V0z8H5NjK1X2J0CMe7Op4Q+wPqth+8YpkHsdWc8XabISaocgH/e/ZDNIMPKPsMCp16dA+fE6L5TOrzmDCfHK0oAXBvcBKHR6wUu+n+kx2Yhw0eo+lIW3soqYXdpNMOiqgof9VbhiB24Kk90rmQg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(36860700016)(82310400026)(10067099003)(3023799007)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eXae0+gq8xb1plxOM83XtEjkK8cciZS6M7p3B4IZnk/nRY21pSTtadAqoaEi3DsU3H9IVTr7/HwhyhxwgNl5gxorxjdLdEh0H/OqivH5zRE8kAXaYLkzoiQPsv2hsdlgsK1SPman8MegPC+s3MT6Y8ZdE8+UJotLpSRG4NWccn7EKieuacx3bKGd5mckT9fsYWLL1U8GiJ4QLjWk7hFZk+AkYvT85+E+EkkkB4qYHVuGnDQYf5dDNSv5McWoZE25ng7OZ7DFNII3WtsaWMf4JIR3lYTOdvYR1+q4qkZ2Jtoa3eSdHqheAMKowhCij3apu6CfJIL1ePrbhLJylfcI8Hp2WoHV10NHyHNY4WErJCbgWyL0Z2oC4u3ve/9BtrydE8pqEuMVKfb/Py75h424fPyFdCKj3yFhQh3tcPC4s+sUft9Iv3j/FuVcbrDiXbV+
X-Exchange-RoutingPolicyChecked:
	IzDfLsIWSLx5L7qsyuimJXSL24xvKxnQChE90JG2JRATU1FgpAWTjX6xFjhGN0YUnuoKS7GOaq8/3/CXN24X1tc+z7J5rX+yGfsFgfBw02OWAH8gRIADjrL84I8CRdPAwSNO4RLL1i9Cg77CzTabnaT3Rd4+ATpk0Jm4kHva3kXQNYAMl1QC5uGRHnI9ObiGP4qtFsZi8lIn58ahcuXkI+MhERNwjXNIWWNOhchcGtgIlhocQt7SKM0XZieQNwvcZaVZLC9C/ZQqAfZdALiNxr4b4W5y1ZhZCz9/508zT76UWCjhqEfUmRT8YRPM3X0Y95JXcvyeXUsLZxL29SqwSw==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:17:58.2009
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9976b62a-10eb-43c9-7713-08df59562df3
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY3PR05MB8274
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: Yef5rBxm3uIQQXz3CuC2SjnNKIy4IK0g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3OSBTYWx0ZWRfX69C/cmeEwh/o
 lm4SImySWoRgF1BsBIKUcQHuRKMizOJyupx6hxJkat/tN8Ov8sNNUzflqjYDQ3ORRMCp6ZJF7su
 4LUvN4KLcp9w6D3IUNEDJlBmYi7fZw0QO9xaN8E9os4MfYM2su2KGh2S2N2IRHYGR4w8Meljt9g
 s6tAM4HiFPKlUD21rdA+tMCmdBgCDjk8i64PdHgebgCowdbw9T51+ZrsvMs4So+LLWGjDRPrW0Q
 s24poSiYD6H5kk9ERZ6H9w6+UwMKI6tNqr9fQpoLgjgdAWAESbOPZsqB9XLB1tWuM4XN6BFnEFy
 Tf8BiCvxBFnV1ehsUQAXmMBjG6XQ9i8dWEsE5S28oBvYCs93IpGaXL3oAusLkRQCJNgWPSvTpQ2
 ppxmXxME5wD7/WPAevQzxqn6NvLXcwzVXSpOrOqrTVXEVaVCKbJbYaiyVGNYNQVuVKAP2LfwPF0
 hdtS2MrczLyC7wVy/fA==
X-Proofpoint-ORIG-GUID: jbTtPeg1GFojQn228VJx15C3HqKCRFfK
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1efd7a cx=c_pps
 a=qHW1pi9L+1RZ0SKNcL3CYw==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=MvuuwTCpAAAA:8 a=vxvCygjmj2J2RD5K5eMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3OSBTYWx0ZWRfX8cShN/6gmHuW
 xdvn0V1mDgYIsiEGrtjqQhhfog7uln5coCG8Pj1f1vO+/tlxfa1OuojlLws4n4e53eriLojTy0T
 ewvnr+d8NiNa9hQqCIQOmcU8Z0qZIgI=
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

The MPS MPQ8645P is a PMBus compatible synchronous buck converter and
uses the same mps,vout-fb-divider-ratio-permille property (with
contraints maximum 1023, default 706) as used for mps,mpq8785, so add
mps,mpq8645p compatible to the existing schema.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v3:
- add note to the patch description to address Conor's
  feedback

Changes in v2:
- no change

 Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
index 6257a8030e53..e592d556ada0 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
@@ -18,6 +18,7 @@ properties:
       - mps,mpm3695
       - mps,mpm3695-25
       - mps,mpm82504
+      - mps,mpq8645p
       - mps,mpq8646
       - mps,mpq8785
 
@@ -48,6 +49,7 @@ allOf:
           enum:
             - mps,mpm3695
             - mps,mpm82504
+            - mps,mpq8645p
     then:
       properties:
         mps,vout-fb-divider-ratio-permille:
-- 
2.25.1

