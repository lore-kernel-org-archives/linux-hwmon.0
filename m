Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859127;
	b=5DF/ndFZl6XCD3tjoTWx/xidAiYywNQI/msh+2bIeNqPaMBnGFhmv10YrvxUjV9jSZcq
	 uLGGG4/b5Q8YGYVKAhWVhoTOm+kKCr0VSotIQPtTXE09EDtUAf/RthKO6VlNWGPLy4Y4y
	 tnafmBeI2WzmPC/aKjLmvdD9fB+kYbgbyBcSb2i7koXXLPC3GwrrYBD7YH/wwohhyz6yj
	 eKAlpApGmjLJPokg6A/C6MHa+4lNRygg+bQFqID/It3G3PFAkrC3gQf8Faz1KErF2O/JK
	 E9KFkELHrtQDxDR89NBx1jzoxrohYHnKqFgGwh2OsEXzwc1LRuCxN1cZWIndq7ixB4g==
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason:
	 X-Proofpoint-Spam-Details;
	bh=+lsKSOgqDLfaG0PQiFvy3ErFJlsy0iX8iq0ygYSJjc0=;
	b=GbE9l1zm/y4CiXvy2SEHMZlMghgOqhfOXHcFuAcRIqWPkod1GWfTzRTNLEnqzvoIU5/Y
	 weL2uZLkDmDJaoEEBALH0UPmaUPWnx1tJsC55Xqf18RWL05xisbR+i13CLjirTTIQTVYu
	 uV29KXQf+zd3exl1Kx2UyWuZvQPlcYJas/0sll/7oTsGzQmH/Wh+YDABvuBXVqu/+2sTO
	 ZgIC9Oq0mr3DWn9fL1Cd6zpnjhUzetV17dTwAWzpVR0sH+PCVQEEhrkR3DFFdXiJbUVuR
	 fQg4XHfCUCbtrHc5ScNYoQe5NjrC2i4NOOzAYV/r6UKccl/OLq2KfW7Y9+Pqm5wiUcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=gzQz+QEp;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=jqWxXw45;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8237606A31A;
	Wed,  9 Dec 2026 23:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8237606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=gzQz+QEp;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=jqWxXw45
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9K21Lv835366;
	Wed, 9 Dec 2026 23:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=+lsKSOgqDLfaG0PQiFvy3ErFJlsy0iX8iq0ygYSJjc0=; b=gzQz+QEpik57
	weog1Q0++WJ8+h1rzETq3D6BmavE3XyNWt70QNthSlR793RewAsN5sLAcnSX3/Jf
	jdPfi5YCkHJMRVRMk/u3tWkBawjXqYD9y+g+ply0clttaaJ5TNpT2FK5/ZI/rfdt
	sXCBF3FvOwfpyCDB4vuGsql3Mfwt+QRpBuK7xIgbj+8jLSBX66qQA5Xmad4pGUSU
	vmvPeIwicK52q/XnqJaDLNqhN6+MzRqj4NtvUR3l4QZLSO4gTYUdz17HZ9wozisj
	y7sDXKY7FtcmsoZgtd20GL8kLz7yKORJgkGQ+hhvmY0m0dzNH2E9cUCJcjOr8HEM
	zs2d4/zuhA==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010044.outbound.protection.outlook.com [52.101.201.44])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jfajhwk4v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 23:31:26 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UULt/Xssq4/sRMZ98l9qWhmoBM7U22aS0h1YdvK0/2zI3HhaTBIWK2CfBgmhcWB1o8EvjKf/n2d+/9+i+rPr3s2WRBYIxdgGAm+jUUWFux2HUs4eI5m8gHaHC7UBW+gsncW+t6ag50oWGr6onQuDXtLE/qUq51a7lXrLnd4v/v4ofgqfazspfnqSNX1L2sZXmrMy6qfJFQHFxsZJWBZFOgvBzSVHoc14XyNH+EPcCY53/Kpv3AGEIspoK/SMdIs1UQo5/OI55W4+ORG8ThNY71NJCovwy0/Zktyf6BX8+NjZpymc5IVWRjqMqbHb7uN+VvddxntEORu8kwD0/y9gSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=+lsKSOgqDLfaG0PQiFvy3ErFJlsy0iX8iq0ygYSJjc0=;
 b=k8mNnWwZzXHkoeAQiK5i5XPTofiPnvZ9pO/6SfcCknmwtkSAso+oq8cZMdH2GxtHP6Niv3Rn6mcmgtA5CzyzA6oQHflQ2OCcAhOYYaTlQSE6cDSo5dq60RrxKKv5gJIHUf1Rampg58W7Kt9+64N3TFtZcaZkllK8XGUBXZvGFXPUjgs/dwRQcVPdx+K7YVNifJzzsCAmQz9F+dEmHWmXfraQN9nFsx5NOw/faTraggoaujg9LUvWo2ysBMSfqqLlZhopJ4YSVxox9hd0lm4FdwHmGn/1HSG+bRE+Yq1F1KPs0q7NHNBe/naJYrFpy6lxBs2Vwbt/c9Al65oxTwGbzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+lsKSOgqDLfaG0PQiFvy3ErFJlsy0iX8iq0ygYSJjc0=;
 b=jqWxXw457OKSJ1D6XryiUo62gTEQPvN1s2GclSa0jizVCKYkwAoloy74eEtuZbN6i3xkpntjqQOP/lg/e3YeLMlY3P9siXqRSF3sMO00tumpsOVF659muqC2BNBLUSTITaE2VueVkRUNUp42/6k5PPRy/0nNHADu3qG0DtXf1IauGTJIEAZjy1vF0ZzjU8WiVPKg1D/PL0gU8q4vxVAp0j9OY2+sVTksLa9LbbDAH3IdByXiJIK1MXB/9bKoU8qxKuyKaEDbkqUCJGI8io/wpWsaxzlCnrW670Af70sdF/3TVulZrOapuJqjxXAB86phhEwx63UwaNcwB05ln6LUaA==
Received: from PH7PR17CA0052.namprd17.prod.outlook.com (2603:10b6:510:325::19)
 by LV2PR05MB999083.namprd05.prod.outlook.com (2603:10b6:408:3ab::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 23:31:24 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2603:10b6:510:325:cafe::73) by PH7PR17CA0052.outlook.office365.com
 (2603:10b6:510:325::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 23:31:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 23:31:24 +0000
Received: from p-exchfe-eqx-03.jnpr.net (10.104.9.50) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 15:31:13 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchfe-eqx-03.jnpr.net (10.104.9.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 15:31:13 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Wed, 9 Dec 2026 15:31:12 -0800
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
Subject: [PATCH 2/2] dt-bindings: hwmon: Add mps,mpq8645p compatible
Date: Wed, 9 Dec 2026 15:30:13 -0800
Message-ID: <20261209233013.3461244-3-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|LV2PR05MB999083:EE_
X-MS-Office365-Filtering-Correlation-Id: ba3699be-f0e4-49f8-2a7a-08df564c8a04
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|11063799006|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	s2TU/QTbCt1RPpVgmAm/0shPJ6hiAyzbANmNKnbPlPivaETSwpiVTu6XVvton02GqRfc+JZrcdKaeNe12+V9XOX8QqOYbKK2C194qbAkzsMTipNTyiTArESBzC6O/23D/AKqa+lVXG4PN7/F+4Sb2mLPtLCtUBk9OtMtkUoNIVB59D96Tn9OuOqjnmOpE2iHquzkcgkhF2c4ajtarDOMh0zV4tiMnwWG2PBjObM8m90KgDDlAZRl5AQ0em3h0tjb2nXZYeuk7ySioWbZ9IcXzur3Rs6p0XMmYkijkmH/TLlROyTniRRVvso+jjhcUYuc6hCiFk//lyq8PQXvkSK//QoDa5dj0VcRHjJ2ugQNBK43X1Ss2szT0Jln/BVUHY43EQwFjfwMHUkGhvIBmqZr4AnsVezf1OjPrWZ+Xt3O23g7CEhs+VJiAbwWIH2UpPxNRvlvriqb8atC5Av9nk1ztP0FjlYhmlRfMG2jlN5ErksDUkXcBYcuJwm/4nvMF3k7fkpX4bc9XByoyMP+/j1bClA93Na6/zEzIJ9GhqSCAMMa/3cE+D8QyKyyE0O8Y1yl+3MbVi42EGhB3CsWoEMVsssk/eYgCkj1oq7mNyecdj6Gfjg82zj296Za7GAU14XR8390i/tBOtNxfYzBcxheXNPrwA5wvygixsmD7RBOW4fDxqRxv9kGQnvCVT3jxgT2I4qnae1vVvTUHh4GYZhL6w==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XeyyvsaQ/oEeh8nYDMUGuQNFtq9kDAdVaMEJ9yCCmijpPFOWOuKpFaxwyDM4CL/I0WtYg8SJhsqp/nzeYD2pEoO4JrYXoxTs9+POAOdfciOFQ3pDREDOaF+/SoyQXUqNPuCw7kzMf9EzLlOL+3vSh4wxlW4g6Ns4A+jPD2rSboHGioQlnpz9jFennHq+lyrzO+U2g8oiBkxe/qFWFP170xY3rzHIDp0EtcsJehbOTf/YNJFVEdbDtAVhcJa4nzXOX3dD+mAjEtMG/gfgk/0s9WcQM23DfYArmX2bV8e1ipP1gr9rmpVkFGbsPqZx91PsF0xUsLxNqO2iBoUUTVWp1w6IOl9OrupQfy/vcBCf9GuyQ93fwxAfj83BIFv+5T0VgolNR7ykbrkH/Isi74flL7/C+A88oZPm5yDe83BEKynN8tj2V1f0B9OKdjmInxbd
X-Exchange-RoutingPolicyChecked:
	cyF5s4Vf88KFYeLEGMUNn+Fx9odogCT2YlTNWc7po9bAb4fXkjaa0SjpfsI3yOe+Yses97Z+9ZPeIoG7DjcoL2RTyr58RTbQeP4lNb/L8LvDpEelQw80Th2IToywvAcJx5Lcl/WiO8f0otkre3kpqdOnU9sQFfPIVVR+WCpoRbXNs7hMpUpuhuj6J8lJQvjhvcQUgqD3gmUIA94MFLZhbrL8tBXBrkJCfrzoCjYiMXbXbnELWP2EwpxypBIjkAsFSoGRP8pv3nkM8H0kKuaKjhO5JAUKunb0x2/puQTG/SGCZLXV0sv0pu/42WQTzpFoHD3KuNfmnH9Au1hac3C27A==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:31:24.2304
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba3699be-f0e4-49f8-2a7a-08df564c8a04
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR05MB999083
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfXySDPv+LoPOaZ
 wRZftiQQJr3xdFAPPpda6WUdLOGsrkS2/1FANUcH8+qJl1DR2Qi1gamj8HRig4re3LGx35Qfb+4
 er+RqdClzS0RFiqG31UYz1nkfRgZVOU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfXy/Kapm7wciR4
 4T/UGCLgqzPu3ZmXbBslFN0An3aGk51iYT69F04AfpVyxcS+o+h2LL1Rsq0krWg1brKyLrjIn9z
 QEkLtxIqBnowxm6fnLxuQ3EdRpyWuV+lxGDgIe7wksAuBh8HRo3ruShxd8JWtAswFBuIEe54o5K
 WO+rripP5JSx0XP0I7OHmkiRLI/nZXxEX70h0AVK/rOcHdwbvvwigT0Sk7dCS9YWMtqMbaC13T9
 5YvFNxVvPvC37JeixAwG5pnUbQ/1Tir0cO13yH1XRMrA2KuwET5lxQJ09BaJqcvoTKgBOBv4jjU
 YetnS8xfa5GQKayJwvP0Y67lT1Y8uXua8JZSXXSeqX+i3rSoNkimC4qMGGDpKmx/aYf2uFDT/dG
 SWPPszoA2/LBcqBAmxjU1mM4HPEz4kA1Yz9WisWOUXGhvjvwhJq7xwVcPMTaF8Jcun0n+bjR4n8
 1t9dRE57zAbr9Z2sy8A==
X-Authority-Analysis: v=2.4 cv=ZZKIpcVA c=1 sm=1 tr=0 ts=6b19e4cf cx=c_pps
 a=BI8ydP9R2Zc1CK2A4JEEvQ==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6_mrDcixewTG61oOsKN3:22 a=MvuuwTCpAAAA:8 a=EnaVPKxAniinKX0_4eQA:9
X-Proofpoint-ORIG-GUID: motltp-gR5gd-W4VyxYS35VNM9l1gUPw
X-Proofpoint-GUID: WurD63fKYhyUmQEqX_oC07NQdSQ3v4-5
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 suspectscore=0
 phishscore=0 spamscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090089

From: Debjit Ghosh <debjit.ghosh@hpe.com>

Add mps,mpq8645p compatible to documentation.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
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

