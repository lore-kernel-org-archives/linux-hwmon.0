Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150399;
	b=TeLMC7F0plE6WondrIIkZ4jecmXk8odoPucxTv704WnSLqR8e2qRbQ4jZkAf+OKA0fPV
	 RaCtn8owrOAMMbzrWPsTS837i+RBC4tB/I+lI2MMm3EGjVA7jqpJaDbnxsG/rV2m+0ucj
	 NlYugNfUhv/HaLj2QVUI9cpyVMP3ybvILpkngrEXV6Oz9sHY+2/94+AsBcE2WLx/bz4Zo
	 R4nCOOMzlkaHqd9jUz8SVJLx7PAzRS5Xo+7kq9XcGKV4PoT23eN/dnpdmj24TfP9tZyQt
	 Z1b64n5oCOueKB9+4kqRbsTYVuPX2xEAP6ccYWj2ibyEl9xeqnJZIzPT3HZAydGzNkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150399;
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
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=w4hP5iWpLplZ+g/8+/nO8K08MhWRuxZ3GatL/6C6lBo=;
	b=XTCnv9I0XdAaJhrrxk8c3g8wjMFAe75XVeGJS6M+ty/25ceAl0KHyUwWs2FpJKfv2HO4
	 rJ1F2nPJX/F79e5LhEWGsEkO7+0mwkFkwqCo5pmQniN7IGGX4rU0CR3P8FIiKegIZxzKW
	 H53PK0tXupogtedBEaSr/FugqzCtv/0AhG1F8AJORrfZdUF8XKYxX315xJPoKwz62evij
	 DpFtxgABjap5qIa40GlBsoTk6+OQnRWeadvoRODRmThkLLB60zqV8ojb24n5Yc18mYgW+
	 2est19IHfAHK0a9Kdfa7OkFSXvjUKAkKR3RpfS8gCo1z5RJ5/Tmj9UCysH2CFmsu1qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=EZMXxH6l;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=fWNhndFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB37606A320;
	Tue,  1 Dec 2026 18:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=EZMXxH6l;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=fWNhndFA
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F9GNb1652722;
	Tue, 1 Dec 2026 18:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=w4hP5iWpLplZ+g/8+/nO8K08MhWRuxZ3GatL/6C6lBo=; b=EZMXxH6lfe0F
	N3CH5ijPB0+/T8+W8iojOZhy7PyLzdV7G1/sNHg5TgyTGsH+g5LtP2jrsZ6oWTiz
	dLQ2wG/TCU0FFBn76MMfurIdGb2eKEmBSe6gZef1P0TmxGBvSMVYScDLDn+zqUoF
	af2ZU5d3YSv1VchCy1eJMORfN0bL2MVuR9DqffuYvZzHRRpw9ffY7AD09zzu20VZ
	wPoIkOB2g94UJV16jqVTbIjUu5oRPzIdYFpYLswwijRUlCi9CA4u0xRoqmttpieD
	TpT+fn+jdzwo49qNwzmbsIl0iodnBLQxJWaf2HzFw7L57o4n5ziMiFYZZMm4eSbw
	m8/qeAvHYw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013004.outbound.protection.outlook.com [40.93.201.4])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja0bnban1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 18:39:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sj3y3DgePt9SBmzC3yqENkUxK2bcy0fqV3DHhy7VdZxQvdggI6DebaEmPT5gGih/0zPeWfs0F4uy0fwsZOPsX/Z6Uc6f83tRboFGiu8cCfTGjqwkzhLp7noFY6XNdYfY3txUGKby5XgdrB6mWzIYdbPPSx5ZYFjpkfdIo84tbHi7y4ApbsxGZZ+wTTtwgZH3XdLkfaHe/IkjMjSirTEBK2pK5//B0yGgJC6wzbEBBHUYP+7qEdu4R8jNbN4ONyvtJR2iS+xzW2EYnbov6A4elrHwi0TGgiQZAQsyZoR9ob05yw2SiB2IQop4I8O8y1vfIl51i+1ljEl5Zb9eRTbXNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=w4hP5iWpLplZ+g/8+/nO8K08MhWRuxZ3GatL/6C6lBo=;
 b=Jh6fWl9/PMg2pZ6QsEA3U9Cf+6ER1iVJmqFf9gZSO5+StO8w+QodR84Uv7S+sEfUoFDepieTcuomQ5axLoAHP/R93W4ZkailOgLFsU7R16gPw98vBPLBeEgxP1qtZE07UFBhHgN/APAWPLAYnB9I9/Gy+ytiBOmG5Xvat2UH39Z06UoRspBrHiCwwXaLu0ny4FDBk9npU9lKHyInEVKRy4U38liYpqgGKOAu8vHge6PoXOW4uWJW+UWqzbD4w03MpV/nknFtX1mLerE4x7tl3mB9Ubtk9Ezf/2oBNJUbZTWn17+eBX7ISHGqxMl7o7/61R4vseZ6F69Btn3VLKF5pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w4hP5iWpLplZ+g/8+/nO8K08MhWRuxZ3GatL/6C6lBo=;
 b=fWNhndFA4iV3J6FdVb41z2yPL7V2c+xpuSO7uHWu87qTGUNmlu3do8sgTBJEwaGQeOC06qvQCKUvNkY4uC+mmYQle4bbUAn7jj0ad6S9MDI9k8etEJoYVxDykcVddF0dveTc6uB4ff2yNsEXVgoGSBgM5AWeY1JAPUo5L+RFD97Sf3FqfSbEeL77oKCeM1ofWSDTmWWO2mP1zhAFA9ub/EgfUhPGYENwWuHuaaOtMGJBEaLKQ0mfi2WcGcyoogY80L/ej3Ldv2tLGHX0qrYcX8cDLGwyXoNjlg0LaSZOUtNipzIn3OPmluEeuAF+yZbX/ZIFrcprGIRFHzCDfttcMQ==
Received: from CH2PR19CA0023.namprd19.prod.outlook.com (2603:10b6:610:4d::33)
 by DS0PR05MB9246.namprd05.prod.outlook.com (2603:10b6:8:c1::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.4; Tue, 1 Dec 2026 18:39:04 +0000
Received: from CH01EPF000BE946.namprd02.prod.outlook.com
 (2603:10b6:610:4d:cafe::ae) by CH2PR19CA0023.outlook.office365.com
 (2603:10b6:610:4d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:39:04 +0000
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
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:01 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 10:39:00 -0800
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
Subject: [PATCH 1/3] hwmon: (max20751): Add support for MAX20754
Date: Tue, 1 Dec 2026 10:38:57 -0800
Message-ID: <20261201183859.2704824-2-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE946:EE_|DS0PR05MB9246:EE_
X-MS-Office365-Filtering-Correlation-Id: fe05542f-7291-4a3f-6ac3-08df4fda603e
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|82310400026|1800799024|56012099006|10067099003|11063799006|261022075727099003|261021121427099003|261021123027099003|261021135927099003|261026121527099003|22082099003|18002099003|261102123227099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	vNfzjBd2YfWpX9l0ILS8y1KbOk0/73mr58WqtTpbBKf27VS08Nn4+ecjyTDCFtAPb/dnqWO1ztrhIC8WRz0fv2gk17oh1425/t9Zu6Uk67qufm6EYHjSFP8F/XPHSTUPf+OKPkyrmFQIe4pILTiYCJEPR5gPBh2madn5Es1WsOnKVYS+y7Y+3QmUAaRbfX5tPosaFXq4R+CPsMkpl6ciH7J1VLWQO69YLa3zolgj7QL4GzOVlUMCIbT17pnnCaiQI9vOXjzrzdLYf7UtBsDvkgFj4WPsJTOXEGTT0i+x7nU47Axs+4w3GkeU3wvZCQqprsQnHbQkrAYOMsX4RfH5io/WQgZ9rulw+ZG/ohnSJaPcfpXPUhrLtc0ChwEzbt1RBwYC7vNr81MNml6gAKCkrX32oFzW0EsqMDe6rsRVTgjLmeuytePxuM/P1XXTWAnP4DIq4IxAU0zAQ4AFEOlMYf661CHGIECg5uzRQuJV+fCnGPWWNbC+EHciqTzk6WVuiRXIPbLLO6V4ZVoX/pHZhkDLiCbMp4WcpKtF5Z8DfZJbGdNE67y3VF/TP8C4xGLW8x0dbT4+m4slqw6+YdSp7GTW42UnSb+9Z6Svfx7an5WsnQsp7tnHZatObDKbnes4+nSO6cWIKg3NeOyxstdDSw==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(56012099006)(10067099003)(11063799006)(261022075727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261026121527099003)(22082099003)(18002099003)(261102123227099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3Z2e5JY3H5aEMjS0gP7TBhWlo2bDUOtkuiqg+ZxVAfW9Y+RdVD4eNKYAioILFmtyLU2mHIcgUg1AT3/c2jN48A+f5a7kJe2VGyiRGzFeeedZfya0n16J2wALUvUClupsdXHP3GqBaIXX5xUN0OISoZ9mHlFffMnz3Hso3jNW6im1oYwsifG4J3pQkjQOjla/UBaRM6tTjgwUUNpx4G2m52bZJXaLdSMMLiF8OOjYIzFTpk4J8vNIoCDu3Zi5VEQlyHx+X/tmgioqgAewZx6sDzmZmHXF8cHN0BYuMO7AemryahMr97n2OQSwk76Q+6bABdiVh0QJ+BNwXV6Bxq7QmRLewoqHeGPXcJZpThhcwmQFvBE0to4e3q9XvnVNOl7zAPovnSDcmWUXVST1M8hooLfHwdGjdkQt1D5IvFF97A822ILYA+4lmp3Db6z5ils9
X-Exchange-RoutingPolicyChecked:
	OdDc8IItHRu6D0z9MhIJnmYGuKbS3kvMlTtQY7v0nnrHGNlV/KpB0Xw7Arjs+PGSm6+r4PZeJVmHrVxzSzZQlB4ENHA18tMpkKOdp0uJGP43KjuMXH8rbU7JUzLOARMOhXoGQaTyqLFh5xn0UwEi+tBNHE8G4bs1fA15myuM5+rhA20aSSiNDa51XTRvJEL+ZFRUxuKHtivaT3LPI2XbisgAF7A23WYHaLB5SW3SAteXtaONA8ovddkihr0NPbtaNZwTjO3s6qllh7cJYLERZIzSlpCHw6eMHEG8Gi10cGpuK/kSG/leVSEzfmyHieXmNSfI6jZn87fO9Fyom2vTtw==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:39:04.5016
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe05542f-7291-4a3f-6ac3-08df4fda603e
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE946.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR05MB9246
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 6PW1pgfTi4WwZNCDyVIL0Rhf9QMQ3q8T
X-Authority-Analysis: v=2.4 cv=Qo/LTlyd c=1 sm=1 tr=0 ts=6b0f1452 cx=c_pps
 a=WUa4KgmVXsEXRBJPWwSZ8Q==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=jtbBNqsHAAAA:8 a=gAnH3GRIAAAA:8 a=OUXY8nFuAAAA:8
 a=MvuuwTCpAAAA:8 a=_jlGtV7tAAAA:8 a=jhYLyU1lf-qqBOJC-N4A:9
 a=RWaeYqt-Cn-VcsFsiLGo:22 a=cAcMbU7R10T-QSRYIcO_:22 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX3dqog2PpLqBB
 +6INqiKiQKQfSrlsY3QT2Iuv5hwWfyE1r6kwzk6ylzA3Z8M0VOsEgcdAniMdmFIwZBoA3NUa8fz
 e/PK1JkZVT6WStIlxduHrfeAgcq5NxE=
X-Proofpoint-ORIG-GUID: k0uKaCAmBfJl-D4KC9GkEnulp-k0EM2n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfXxcUwhnUmO0d0
 csONE9Cdpeyb3g0piMtb6Qkv9e6RjUocnBj8dJjwVBclPJyVO9NzftPt6ciRxZQl/JaHnEiWttr
 3z3ofpZCWNfzIO4SA7gO9LDG5Qwgt5K7w68VpquDDrikpP6X3ff8FZ7lUGleeYB2ehmuAJrl3vx
 WapmU0XbLQ1hdcrSFo4KLvS4lsnmTNehYl4h/2jNMw//xaQReUMSVMrhKnE8iLad0lcbRU5PSAB
 rdNUGdot+KPFurCSfVWRebzM/Dv8JWo8HQtTSVPJ1WXZd5+LZoZJ5wGS3DlDtGeTuGbwHw/ZQIO
 QAUaanuWwSfQ8soJIyN1qu7dCnH3f4l8bIJtSIDQFalONJcbaAqj1kF2A12Hq5Si2G4LizovpTl
 tNQbIiJFjz2fOHM5GTNfwXKY/3W48LFexT4qkrq3ypIGy0toKbRXpuUer2fGkhSTpdnefcDpTBj
 6IR1FCgtMaeSv7iByxg==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1011 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 adultscore=0 phishscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074

From: Georgi Vlaev <gvlaev@juniper.net>

MAX20754 is a dual output, configurable multiphase power controller with
internal buck converter with PMBus(1.3).

Signed-off-by: Georgi Vlaev <gvlaev@juniper.net>
Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
 Documentation/hwmon/index.rst    |  1 +
 Documentation/hwmon/max20751.rst | 10 ++++++-
 drivers/hwmon/pmbus/max20751.c   | 50 ++++++++++++++++++++++----------
 3 files changed, 45 insertions(+), 16 deletions(-)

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
index f9febefce02d..8a72d16795e2 100644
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

