Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174902;
	b=ES/JbShssqkaew1UHtqt8P8FZjGBPxtWYHEw/ydsDP0Qj/u/OqXJAuAsT1cnagYmIxZU
	 dzC/xjioDi+ps7Q4ZGWfYb6fwYyC6xB7DMqe1b2dqCEVlYTENedDVBMVAYcsThdMWDRS9
	 InMIgVpCs+/5wEepMYFErIy6hdO9m3BWA7Wpob3WnmkAnKr8vQNZvfppAyBPnRHRuIyX4
	 843nW3sikrITe9lVg3fkaeMK1GgKhQTou9pHDza2GnYM7aPtg1I+YVk261tvnG6cw1qPK
	 6ezXZO+TfpRr8/qm13NbIpNc2yHJ7OeqhARnT5YMBsBFYH00xqKluxMT0VTEWqSlTQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174902;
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
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=4o96ArY+B/2+mpdWKWhJE+JFHRH/+A+fCDzYJRr++M4=;
	b=zHpHYU6Y8FyxLRttFmt7cMNBAShVwML3VJYWJhivqhPJMunkQYkWeCWfOEFAIB6M4UoT
	 G3zrZK8kP3HSjN9bBMpcMZ1UQxppII13XrK1j39RGKvCUKtj2dKUuJLaAK64cpLKF6+vx
	 IRt/ToOCDKuRtSyNfKPc9k95FoKFsYU2aJO+D0R5Aeb2eexteRZaR4FHdfBENDmyUHU0y
	 0C74JHn8Ftb6H9cu5bsfHlyYelG7VbBhGGFv9zRNjw6rEEoAI3j79N5aeXYgzu7HQRArk
	 gPTvApTal0toAZEuu8WsopuGX1sZygU2BdznNfT8MtAplS1Nl2M2oZBwRH4oNUSLiHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=fdc3L8uq;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=PvNfbF5a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB0F606A68D;
	Wed,  2 Dec 2026 01:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB0F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=fdc3L8uq;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=PvNfbF5a
Received: from pps.filterd (m0134424.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B20F4kx1965821;
	Wed, 2 Dec 2026 01:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=4o96ArY+B/2+mpdWKWhJE+JFHRH/+A+fCDzYJRr++M4=; b=fdc3L8uqFK7V
	/N3IvwsaI1Pqep/yxyvUxayy1n8autI9ZVn7T9aoeKr1oKMlQ/a4Qo5sofpJBDT+
	VoqTryZ8cFRJVgmlTd5+VWN3qwLfo30YyUKJbjQRo2FFlChh034i0LQotcE/3jCR
	QwTof1hRB2YloCkkS7G9lF/5dlMHz15UhGS4MrhO0RhjXbkxGTOxCig66sCvw6nO
	QoiPmR5fiC/1se+pK9C7CHSaJnhm/MCIEZ6+d2eeIMuvKSwdCnwaRxxGu67JSGT+
	JWwG2bzsDEp6sJb5CBVYDaPHHZ2ByLYIF8wgHVFpTV8nzNnVsvfOxBGB/+jhRqob
	LS38J4pO4g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010063.outbound.protection.outlook.com [52.101.201.63])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4ja8mfrsjr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 01:27:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+hfKh2Y1F+qOQvVs0r/zdOtSurq033lAPZ1UStQz7+Qpl5lgHtjTocFz6WbOZ5HmQ2Ofj88a/nUoR42TQVr+UmCNsKzrnUkGtjrLiDWFvuWSh7fXYBcyPvwK6yhENMV/fxxwHw9DDZyCnIRbWBqmagKsWO76EikI62mFZyJp2b8M3Qyi1i+bysxswcYoEiNlijJ9vggDcMQVE1CPfbtM6Nh1HOrcdvhkaLk0S6cQmkYbkIr5a3FHZWettBKGxUUuQ3Q/bGik+ndX8qeqOet5Eue3KRyqvflKjJgICiz948HC1BDUDHXEopa6XvfmWXWGu4nHAbw0KVMnSx2VPGFSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=4o96ArY+B/2+mpdWKWhJE+JFHRH/+A+fCDzYJRr++M4=;
 b=gQLAtVx5rnmi0g09NFFPqYbDddbil9Cv08Xmgh1D0/hVICOolDeXJCEL2HOANgUjPv26Jsfh2POwYlgk9Lv2+Ux3gjUijC3Fbdx3eqYZ+LsLUTJ/O1lAf1zLubtBWS7pG3ZYQVUz3/PeASYA7MJBvO+v16275MZd3Zz3xr9oxL4sXFec80VNZsdZ3IsBG6JCTYf5tQEpTQQV9wVR5im5OsN4XwZkiF+Q4AsiYH1zSlNah/olyleAO6MVsJSkuxNfEME/ZwFrKBEoXacubNWmldWhdBpuaQqTDKks/Y/sShXLgXTItcg4BMhCvRz53f/teuFhmXHHfOeIerqBAcAZjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4o96ArY+B/2+mpdWKWhJE+JFHRH/+A+fCDzYJRr++M4=;
 b=PvNfbF5aDRV/fHAg/Xmbrl61WzgoQFf5nSnrFeLqJm4waUYk1X1csEW2ZNeiVOLS4JBGAP4sInSJuYZyTq7mkg3WsUWbeAhM0hVw+MPbw0QQAQOiFWXUjWI/MepURcUs7Bb+utAW3VHqpUwYiMQCAVqv6cbSAnFFoyvLXq3vWJ3ovq2HEi+hCJ/shw8FymcCEHssVgQ1FVGHWErkb9C/DFLdDn1TC6GiYvbvf+l1mK7cqYS0fqwn9KJ4MfLS+tm/iSs8vJzJf1Y4ncx7GJ8Z27Y+VHEsV1cte8SIh9RfOdyp87jhT2MhbJFrL3MX54ga9XxzeovOUDNFwkUqvrlswQ==
Received: from CY8PR10CA0046.namprd10.prod.outlook.com (2603:10b6:930:4b::24)
 by IA3PR05MB086369.namprd05.prod.outlook.com (2603:10b6:208:53f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:27:49 +0000
Received: from CY7PEPF000000EA.namprd04.prod.outlook.com
 (2603:10b6:930:4b:cafe::47) by CY8PR10CA0046.outlook.office365.com
 (2603:10b6:930:4b::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 01:27:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CY7PEPF000000EA.mail.protection.outlook.com (10.167.247.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 01:27:48 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:45 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:45 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Tue, 1 Dec 2026 17:27:44 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <linux-doc@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <debjit.ghosh@hpe.com>
Subject: [PATCH v3 1/3] hwmon: (max20751): Add support for MAX20754
Date: Tue, 1 Dec 2026 17:27:42 -0800
Message-ID: <20261202012744.2802478-2-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EA:EE_|IA3PR05MB086369:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d1a1472-b23f-4d06-9dc9-08df501379ee
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|261021135927099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261022075727099003|56012099006|261009223027099003|18002099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	C2RDk5eQrKxXX3ikXY2NCpm47Aa2Xh79x1m0F5+3Zj/11D6AtEDe8Db4TXkf5+YQiJwTO3VzaFRN8Z+tKiJdPg8GPYGIupbt2ABmnmmIFp68VRqhXJSO0YvLA1/Z1oxM8q453WfTDzHBn5C1ytfs9HjrREKl/QBzsAz7KL04/BggA4ccmzBMQDnFmioH3hRda4wmdw6Nl9nYRzIBFe0xEf5znixWnXcGDzbVVnbQu5PAAZdg7cEk76Nxf2n+td+xYQXCFoL4v/vIA4ehtEMJi9RWmD7UmxF44n/KzVFckMhq3UPm1WjcltAZGZ+rCbKIUaMpovLBpvTES4ltxrUHTNBWGxGyj0DfGV4YefGjIlu/nE2T1lk9UnUTXWyEIYF83RN+Y5cX7oV1ekBTnwA/br2TvI5aD0PW6EH3XkG7z30LCYLJsM1dM2hz/672K8gkDIHIW9iCVSGBiqVt9+2vc9U5LuojiZoI2sESwwsuGaDH1+VIdyLD91UKojpPYzMffwytFVkclV5pcb6uVpkFXEmVBrFH8bm3tylUnRFYd94qGINn7/gXwnwcv5WABZbugarclz6ZT+mVC59rGV7ajBSl4lIdSOTCx/NsILgTCTyp66RnJ28r/HCGel+Ud1dnaw/N+9xi1Dks0Ql3HBYM6tODBsfNpzVgqoTsYteT890=
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(261021135927099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(56012099006)(261009223027099003)(18002099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NcBDqPy6YtZCJT1TekJvEkat3SLLsk3clRviwEugEvxkXzHyhsBbUJoUCZXi1nxtRW5oiFByVMCErsgQB3M88F6LmRFFWYWeXY6amOKkP7myKd4LbqjDU8zFwP/XA7mVpD6UVDWKLYpyxc3mNOPZbHkZf/mWn2Wq/kCEUTLAqz9TaUyO3252lrdAXNwUtGHzv5yqA6P9PiPZ5+mwW8iuSxEQL1hcLn5jc46MBiRn5DGLOc9utx0HmoyYv+cqEWFKpkTlrKFAb0g4Nqp6PZzlLu7TgNRwMsgzOK8yzONHTWU6RjnrulYFTGx364/75FOmrsYjrzvUEb+1o3ONvqXWT1AM/cR82GhkjPKSi3xrJKiboSxdFA8nG6IcOg8w3k+cimlZdF2Wdd3+io2dQuF8eGpnY3vqKrsGFyyl+pI/oiItzP/htXhl/RJBK25EkDww
X-Exchange-RoutingPolicyChecked:
	K7QpKgMY5jC4gMCX0vVuI3+IrAZUWwuDjgox3w8Cm+IsdaS8Y72g602MavsK8EFuuD+FTWIRQGrkKc/5yUhz8G4gCAWtX8ulf7C1dbSnGUFdJMfdQto0qwMeAPVQXwdH2vXQsj7QdGhIQbKg/CTVHn0CmUsiRkUBp/dhxldwOuin0Lki1kelu2QmdumxTfaNf6qpVHX8m8yYcanjQdmkCq6WoBdm/NJt+z6+aquvKCT7IshGLYTp6L82FS9hWGKDDmMBJ/ATI/M9aXuao4wCiG9gKqZ102AgYXFtWvSn8Nbb2yT8C0ZGQfO3+PELnE2OzPiOkUkLutehq2UxeGJycg==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:27:48.9571
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d1a1472-b23f-4d06-9dc9-08df501379ee
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000EA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR05MB086369
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=W9OtxhWk c=1 sm=1 tr=0 ts=6b0f7419 cx=c_pps
 a=f333RhXzhOQaWIE8hCCRDA==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=3haJ9R1Aw3gUfsUHDaCR:22 a=jtbBNqsHAAAA:8 a=gAnH3GRIAAAA:8 a=OUXY8nFuAAAA:8
 a=MvuuwTCpAAAA:8 a=_jlGtV7tAAAA:8 a=FtRrT19Rz-bRcQbXsK4A:9
 a=RWaeYqt-Cn-VcsFsiLGo:22 a=cAcMbU7R10T-QSRYIcO_:22 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-ORIG-GUID: 6hujqVbgYp0PzNMePPJjU1xB4LxKYb3k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX7VykfijNwX/j
 t7KqyoVvSEU0cTJJyR0gHQFovEIS+/b1xW896Q7g7iRmYcNHxd9yeYJaUMO1vytlDeMLnn1voVb
 kRGqKSYH8wbvwrzLamJvGH9LE3TZ98VzPXyBrqkgSgBmN2AlnnU4MLhuOHjnHrCS+Axu1dJFpMX
 ClqA/gd3fFdCRJkZ4tUZnu7arMp/8sP9oXAVfbR74PbA1x4e0Qq3E2oiSXURksBtb8t8msenw+9
 Bqy/vPR2gZwJdTXdPQbeSJRaMI22mQiRnCI2Igg8ge05ixQ6JC2ezQTYEX2oOq+uh5hFcrrOgHV
 b/CSCdBFyp6vBEuXk06/hL/tkG+lkZ2rP1XIQ51UQmk5vgfyC6QSx0RXDWRzia0ywaoqjDlY6mI
 V2Jw5Er9HqO7MFRVedOfISKHbFkS6L6FjQB+evIrzBNbmP3eJ8pCrNbxT7cNwfF1/071FLfb03F
 ZdwixRYKRIdCaa99XIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX0j6ENE0LohwF
 QpxelqCsw2l1+Fl1WsmZBNtqhuddzsksec/iyEmX7ldG9sTIJ/CGtCNwDAPOML+HnXSYNPHDEuM
 HhLLgCf9TeNqacOD8bPj6Le3D7sUgyU=
X-Proofpoint-GUID: TgKTNyHbHRqECGfWZzWjJaQGGRWEG6Xb
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 impostorscore=0 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020005

From: Georgi Vlaev <gvlaev@juniper.net>

MAX20754 is a dual output, configurable multiphase power controller with
internal buck converter with PMBus(1.3).

Signed-off-by: Georgi Vlaev <gvlaev@juniper.net>
Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v3:
- drop max20754 Documentation/hwmon/index.rst as it would prompt a
  warning when doing 'make htmldocs'
Changes in v2:
- add documenting the max20754 in the Kconfig help text
- add documentation of sysfs entries specific to max20754 in
  Documentation/hwmon/max20751.rst

 Documentation/hwmon/max20751.rst | 24 ++++++++++++++-
 drivers/hwmon/pmbus/Kconfig      |  2 +-
 drivers/hwmon/pmbus/max20751.c   | 50 ++++++++++++++++++++++----------
 3 files changed, 59 insertions(+), 17 deletions(-)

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

