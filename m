Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174901;
	b=yuH/yVfUrCbAGBHT6nioKMjQ44E+kkuhVYzInXivxh9fYP+nhGaKGQ9WFnq7teUlQUxo
	 HxAZniBklAqIE9emQ36x62nfmn8CjjU5dBYPcRoxHi29kGgjXtOmTMjl4GCt4k/4KCD2y
	 gZZT9jpJ5OOWJwCpUIgbS/j4/ctNqlp4yCvRe4DxBr9uGMNigf1uoSLaDGM0z6tlIek0S
	 I9wPvKKGcW3YwornrCWAyzClhWeuN3BzB12/f/1naN/6WA2hXafcYE3CFQgkf2ESjk3ga
	 9jX8sRBaV0mtQeytNAjp7IoYE5hHBzL87CRx/P1rL2fg4nJd6XioYq/19ocT+8czIUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174901;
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=YBuYAP8ajx4PF/70zyXPxABQVghxRSK138AGCsWGGjE=;
	b=rr4LSswiOuoTtDqdKjF0cKJ0yaFDue0I15S8e1eosVIc1G5FCFilVbZrWFWKbyvZuqmK
	 Zj8ImVS4DTsrcGj1W6IWXdHBQ7hEQ2wPzTMit0HlwcvN5nv3ZAeBebiPmyDl0Wy8BP8mN
	 MGfu5gFGYBhKCU/LOze+oHvUc1fPTRqbesa77qsy5GDiBPI0J7skTcGk91fKxknoiUBxG
	 Bif+l6qmJiwpbukTSrYk9CypR4HJci8gq8S0Swg8eOPgxN6eVrOVOB2bxBh71w10Sqjab
	 GQSnc/7lNK0KI129FxejU0BbzQ9f9cYk5YEaI14dr4hqtt7nLYPjmiHxk1hR09+bfpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=eC2ddld4;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=P3zMvs78;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E20606A322;
	Wed,  2 Dec 2026 01:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=eC2ddld4;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=P3zMvs78
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Nxxhn2248716;
	Wed, 2 Dec 2026 01:27:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=YBuYAP8ajx4PF/70zyXPxABQVghxRSK138AGCsWGGjE=; b=eC2ddld4EFhW
	QfTgyLX0MZJlGtMj0Z/wi3371Q0ydUDsstI2bhBf9uk4OFIl/b+3q8pd0PLrlAwF
	CQSGJH49+nPFzlNb4PbrrGP/nASJZFf6Ww9ob0ZurHXMsVUwXS56ONl/Jx3ykjgh
	gYtlQ56whprQSnKiQLKic3PZeMBfJzW0TXZi2akPaIKYHN/koUKbFwzBPvbk7udL
	2jbFEDog2mGtoxn6GW+mdOUn7TlFsHAhf6A7YL9aWcGdber3yLC8bn/snl1LxdP8
	F03pJ3mrNEHri9QByspfGAPz09yn6QX4bGegYkOT4ziEQj5/Uy7qeF9RBPst8DVf
	53fu/3/FHA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013017.outbound.protection.outlook.com [40.93.201.17])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4ja8dery1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 01:27:54 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bOE8ZjGn4dbprsHuMIRvpI6tBZwgVz8LwQs1P3A7GjZ1nDZ+7kIBVaS2IL8VKtr0vIBpUK3kkVZ85+/NpfH+hS8tjwVKIXk0ftCiIWVTr2umBVTcNzw0dhI4eqXAGfFjkWMUBYW728kpu17VGxVxnJ3lGqifl+qG8BDlh1p6MOlRwPY5Ll22ck8sAl02wnhUsQCPTTiH0/hdG2+aEfnLc9faFhRygDFipx/3f/UkyARWpDv661nJ2WaFNX+oG8wl/867uVZm/98Q6/LOjm0Ny+rijnJrBS66vtgBYj8DAwZ6jglOyQRKefBxDx851EpH69mlN8MWukFSgcpjirgnCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=YBuYAP8ajx4PF/70zyXPxABQVghxRSK138AGCsWGGjE=;
 b=jfxRhNrXRSfK17SgFqPmRcPhnxVYyHT99KYSFbQSxOliymDOklKF1uytAKBwtSvtooeUv/cB/BSCIGh381QbNYg/vSdCRew1jDUcSOB8Yup26AGheiIrqEnse4Tr9sttTe63VY+PQuo51OM0EVC/sTbsqTsS0iHNL4bkBiXGgV9ClXFpuRIANHE+gTXJFlVcHwS5IDu8d39KvvGLRVJFfNqFhBac+SHP2i44MJgLAFpJVGOj9Jj+ie1Ayyft7O1nvT7J2S5r511ZyJPbCO0xAl1HYHWTpXnVaPFPRFW4tcINlQPbTHfTUIzyKhLRdlOUFqrQIut4YZl+LN9PWidNqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YBuYAP8ajx4PF/70zyXPxABQVghxRSK138AGCsWGGjE=;
 b=P3zMvs78uvlItI0i1CFaFFZl3/39QHYs8nZEbBAUh9ZBoUP+wcrt6LAQ2VQEHmBfqR9CqGqAgcgABnT1FNvY064iMO8suM/5r/h270kyKwaWPBz1GEV6OqdpMRn2d8AHO+6CDirEeC0rah39VZskqWvT/fGNhVw9ca+Ug+PbO/WqD+ZEpR0dvpt2F8lMcWBPSGOx2wTpe4oZQ38nqoJRwoX4+NYsaa9E81A27mjbiuevl0X6+uMI4gnkzi7CBrPkMffcCd+sHvd04OHg2A2pPsqzwcdzRIio37wcJga+72spMrL5pzsT5+7IEqF+YQohdjEEGbvJ/OclOpFrPmf9SA==
Received: from CY8PR10CA0045.namprd10.prod.outlook.com (2603:10b6:930:4b::23)
 by CO1PR05MB8055.namprd05.prod.outlook.com (2603:10b6:303:f8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 01:27:49 +0000
Received: from CY7PEPF000000EA.namprd04.prod.outlook.com
 (2603:10b6:930:4b:cafe::60) by CY8PR10CA0045.outlook.office365.com
 (2603:10b6:930:4b::23) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 01:27:49 +0000
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:45 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Tue, 1 Dec 2026 17:27:45 -0800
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
Subject: [PATCH v3 2/3] hwmon: (max20751): Add OF device ID table
Date: Tue, 1 Dec 2026 17:27:43 -0800
Message-ID: <20261202012744.2802478-3-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EA:EE_|CO1PR05MB8055:EE_
X-MS-Office365-Filtering-Correlation-Id: 0458ad53-627c-490e-8d66-08df50137a60
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|30052699003|1800799024|376014|7416014|36860700016|23010399003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	XK7CMNJMOv+f34tLWdrQrFcc9IeCFSpSgq0sWo1yBkDBTy9ZXp7XGD9hv/qmr0ZoRZvEfRKaACSO/5kLB5x9r72y7421DjmnkUHeIzEhDU0CiP+duC8ZDk+ZyftKwUnIsoyc8yre2rDsY4CGah3qofXDMZwtACMShD4VuiSFKNChnVSBk4ik0X7pQ8GkjuKDPTfwKaTHzYjZh9YaRo14zpEIKVNSyBF56s4QPZ03s+JaaoyZ9DGhdPKagdlqw6AKDmZpj/xtmsVVFXjByu5axsOkerd18g7+GKuh9vu6JOEg2IAtLoAOAKH/gfXYNdSgOYyG/YnIYyKhe6OdVNm9cmgD2kabSNNE9HMrdtlfSUZYlyBFqFwdOyyQpXLSf6tgEpPlWUxQn/uOnRwLMISmm6jcS8tKk3q9/CKc2+p2yeHzRFXTIcLW4iF4dNdCllJIxGZ5H3fqqOZOCfNJWRdIP5xfdRb8cvRaJ5K4pPCsSLRihWWNcoZpxLzEISWhbWZmNxjDCnGYJ0jEeeWIDXR0R6rkK3A8OlEPF0/3EuVFFZXL8kQasaIKKpzR4G/Hq6XjttOa1gYMIoybrHSHcgShzx5IxyIF78tah3zXXM4w6vReiHSZGYW0u/6CWJZd7LnMrpMU/u1Rbu5ug4oEqJHWF83ezlO1v2tlV6zTSqEZg7RHIvMSbP7yEsg8EGra6DSJ6LmMvTj/5SLlSW7H+t+PTg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(30052699003)(1800799024)(376014)(7416014)(36860700016)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sSFQzpl/mcF+WSZmohoNv2MlcoZ9+np71OWRYN7Qcw9PevcjZTHT17BULTrwHUPjH5e8MGjBclVYvpNrdI7t59BCPnjQBajX/ZncnAtqxEeT0c3SfxL8uyZbi1q4gy6IGkul4NPUGGfph/BBIulABiQgKa754rV7l5bpzVkp46vZ78M/19r11PZtpSBBF+osPhTKBJRtqfNgBh/Xxy3Dwmt8kWHC3IjrwXx1fToAg85VyJ11eeHcbbmA5Us6ivhNh7tK1GgxkeGXB/ugWWQQZJmk9b5+TTxanDQbQe7Cw4v+d+8S5Ah+CMLvhZOnDQSgiGyp4489O82ztuLRe4uy3jm0R/PHk2OWCOVinVdnHNalsY43/qX+4V3QlqnJgHFXHUJ9TZmit6SjWNXTLqDOBzhRv4q4yvjLxIzxaYe1AkUutIjiCVzG58On/lfXGGPT
X-Exchange-RoutingPolicyChecked:
	oMHkoQpzZcVktHMJlLgrHlVkkWe5+8Ybx1uqupU8PM39QZVF1PSM7Q0QT7xDur61ggK/z2ErvMeCBV6o/O1xWGL4/bnUX8qZ/af7WRiHd/H/fS03WtPDpem/Za68KrF7oi+JLoEulv554SzP7Ua6zpgkO8LumkfwVUOGDZumESQVS4MszzTkRr/mqkWCxYnoGBS6Ncb9VzbO6VmDYrnuP5UkI6q9Ok9O2OglwkLK69P1RnwJ+R519OZ+vSZ5KKj4vCNe7TxedTPgEPISusdT7pjfnWNZJFslBe1rVkTksykC9L2EyOSRyJDUJftej1wolm3ziUBnk4A9qbJaJ5EBdA==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:27:49.7056
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0458ad53-627c-490e-8d66-08df50137a60
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000EA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR05MB8055
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX155HguxA8jM2
 dWMQ1VqT06mWIaWXu2k9fNP5fmLCfDJLFsE4XL+kimATB8/QMBs7lTwF4dSjij1Ox5+AbjhKHDw
 BWgzVJDBPh/DvjVGOQ3dD5HuzOwOWNk=
X-Proofpoint-GUID: vd-9vcsX1x_wqaDKo7zdWdKviRu19gh8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNSBTYWx0ZWRfX4jWEQB58A8zc
 mxheW4lQtFrJ5kUBFXXDmNd42W5DVREe+fADq4q2d3k+Pwzwg52jf1fD5Y/qS9N0wYzSkg9UbCn
 f4EHmvUbuQiXV0XT7t3MZZ3blzgrjod0ZctjnPj3eLdaV1lRZkg22JHI+QgGwJajoxZ6V+o+OJw
 z7n1wYeWHni+bJ2tru4Po4rRku52YdgCTXN2t5VwdzrfYEl8yHh1elbHAPmzjH3i0AFTQ7PkFac
 v3dFQw3kbCTXYXhTV6SxsG23NTpkMbtyiTNYeIE6Umfb7i9Tn5/AQgCnoEizHp1XhiyDzPdDivA
 E002sbeeg1/cO7yXLgUsZz5wvvFzNtZY2eN/MwKBHe0ju6B2hSph4/B5jcMQlOUzaEzE04+kMXX
 rGpoOyTC1cxKCJkIx3/zzr8YwEI4+WvoM3EZuVCzaH+kFQHKgVl2mefp93qsrcENxzrMEnwwrk7
 TuU0W+yRiuSmdmlcsGA==
X-Authority-Analysis: v=2.4 cv=DKkacCNb c=1 sm=1 tr=0 ts=6b0f741a cx=c_pps
 a=pBKQozjnJ70feg1GU/QmFg==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6_mrDcixewTG61oOsKN3:22 a=MvuuwTCpAAAA:8 a=AM2j61vBm46bfKdbB54A:9
X-Proofpoint-ORIG-GUID: 2eRzhTs3fTjUL6U_oLkIbEz-BkvHx048
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020005

From: Debjit Ghosh <debjit.ghosh@hpe.com>

Add OF device ID table and module alias information to instantiate
devices through device tree entries.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes in v3:
- no changes to this patch
Changes in v2:
- no changes to this patch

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

