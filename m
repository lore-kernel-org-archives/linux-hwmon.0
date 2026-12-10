Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863338;
	b=oQxIajhBX6n9chnLGgR8giaErY92mSEQGL56dKX2RoglPz1bnZDpVtO+f0FTuKjBMq67
	 Xf653ICoIo3687uY1R0dvTCbCo3kUPlqo1SP8SBQCZArppQSnLGgK3OOCGoj9t0Bka3at
	 vQAhSslp2FuIQRyfzErrN8DreHb2tkkrpQnGHIkjhbp3aOPYZnyjkS8AXKWCvK7CuoMEv
	 4m2Hn6i0rsz2JU8J7IO8mK0fvycybOip3QOz9pXVbeWdIlOeYGnk7XZgMm+ReY/j4uBJB
	 uNoZzdE5CKm/ju8WoGJU6cSEwi83/8kHZDLRQsiik6fA8Y3WpuSQOs1Gavfr3/6nfrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863338;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=QXju1QJ27Wx10xjEkGJGscEQ86OpLf3uFFbYcoFQmsw=;
	b=LOqa+MwoAgbFOEwo7wEQJEuQ/ih1KgUPIXV32zse9RXiTCa+ZA9EIrgNOOzR9VsZtI0s
	 Lfyh7nOHXNkwxYUUIuq1bQpPqhzBG3wsGF40K3bdNeDeVKT4bT95WiVLE1ZE8k4ivIqvP
	 r/Qw3JCwKbKMogeijGGWwJsQ7154tebIu10f2sGd4XoJw5ZLw+doeGGNADCx6FQHS6tRE
	 slBm521RguC4s4kq3WTv0QwEN96r6V6bQqdgZlQ+Rvcr+Y3iDvHHd1g6jVJ2FfPWzFsZB
	 Na9DDvqEGlnSZeCqmOhcnLK/X2JUICTIVEwpnv3qgmcxELv+FUOxg//OA6+VkxbeuCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=iZyTuuPo;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b="P/AJA1QD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454E5606A323;
	Thu, 10 Dec 2026 00:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454E5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=iZyTuuPo;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=P/AJA1QD
Received: from pps.filterd (m0134424.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NeDVO1301755;
	Thu, 10 Dec 2026 00:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=jnprhpepp0429;
	 bh=QXju1QJ27Wx10xjEkGJGscEQ86OpLf3uFFbYcoFQmsw=; b=iZyTuuPooisG
	nPPwZgBFHlEGc4pPaT12v/wmdJ2bJy4GFD2hvGwyYHYfuG8lXqs1aKOA2Xi/cmjU
	ESsmqJBQYmsC41J0cVJuou3utVdpPDa2FFgX5DJjmHza2pFr1lZK+bgNUGjVB0yX
	wDGgcgoiVJdIuTg42zRDzaZm+sMJFRfFcvJh44KO9s6hImqY3rD/psZdFm3x0eU5
	AXIswmg/uR9ns8ckVZpmAIEhWKsmO9V4YLhqzpOIi2W8pD6f4l6vxHlJnCkFAhll
	yn582Am3ap/1shvAjG9Lm2VbnmT+XPHffFfK2cTnx7NMe6zxJv5qKqRR0aIlqkhH
	NIWh5HXipQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010046.outbound.protection.outlook.com [52.101.201.46])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jfgv6gqvg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 00:41:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=goBrjVPF92hbPdRcw2BtC5V/upnfj+sPVCp1WszIedsb6+9rf/O54Ub9gxAqiHQRzvVRQlm4GwUnYXNKUabmayXCBbtfV9cmL15WfjwxffVmt7jYDentnNgrKn4GlKpZazFZdism1SMdJ8qDdJq+z4FpFdFTg6e1uIHXO5qOMxS7cJFEYDAwN0gmNIYKENpW+s58vkFASKsvpNZIL9In25FUCHYg5HK+XS0o+K5YpJKxY1w8oNbtdJi0pXp+c4lXLpQHdF4L2uj0vxcgYZYVYjM+waT3XfAd1vVK98PXaIjmyI+5m8flfOaBC+xb7Po2ICu08VbMbZi1cs+cGTP71g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=QXju1QJ27Wx10xjEkGJGscEQ86OpLf3uFFbYcoFQmsw=;
 b=Da7TpEZjxajnOKLCjWlhmb7IKg+fXwFIa7tUNUoKz2lDUyaSz6NuiyNTi7GdKvNeulgv40e2RlMbogTpY0LD59GPuMQYqQ6386FhRsLY3WjQkH0OP+/k0KI5ydhz6P5zDMrXtbPF9qC2Fo88eqz4w7vrsxaISuMdl29RkAqtjb8BJM/1hy6gG2YSM97/l7tJBoYKa8q8xZOH7+ofx1unkR1IU9aNSCsECpVi6xlRYcJvb0a3605ZnBcLaIY6+mSQBQNCoGt3cZ3FuiiQ0+3HVhmcDx2VQaqEC0VkP6JQhHn9yranYNZHk7hURTkF6Xcali5dMkMMtZ9edNacGjaGhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=roeck-us.net smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QXju1QJ27Wx10xjEkGJGscEQ86OpLf3uFFbYcoFQmsw=;
 b=P/AJA1QDmd0QtXBd10TMAFdinH1N7WIvk/s37pvNldUEwaVN6l+WhSFCPEVs81i//uLDrLCCpSYrCpe1wLEu1kZDnMivMiugnWGFed/tXVlRmWE3CAhoLIEQbQgUfngyHHHQ5dc4tYcDrv5E515U/gQFhh8rtUTXSG/uPSHHAvc8yDvz0RaSuKj1PL1/cBiHDWT+wsp3/D2WqYvkKc4GZQgCY42+nFzKqrglk8Ie4HSj447Il4NIoF+/4x7kCGkb5x/v3YHDyZ91FBhkvS1YGfuxPbtlugGq5Px7QIEp6iCsO081tb3/sCq3QgsHFw867D7sbYKILq7yeaseQHiRJQ==
Received: from CH3P221CA0002.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::25)
 by DM4PR05MB9088.namprd05.prod.outlook.com (2603:10b6:8:bd::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 10 Dec 2026 00:41:43 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:610:1e7:cafe::ad) by CH3P221CA0002.outlook.office365.com
 (2603:10b6:610:1e7::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 00:41:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 00:41:42 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 16:41:40 -0800
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Wed, 9 Dec 2026 16:41:40 -0800
Received: from buildcontainer.juniper.net (10.104.20.6) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Wed, 9 Dec 2026 16:41:40 -0800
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
Subject: [PATCH v2 1/2] dt-bindings: hwmon: Add mps,mpq8645p compatible
Date: Wed, 9 Dec 2026 16:41:33 -0800
Message-ID: <20261210004134.3463111-2-dghosh@juniper.net>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20261210004134.3463111-1-dghosh@juniper.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|DM4PR05MB9088:EE_
X-MS-Office365-Filtering-Correlation-Id: 62cd20bb-b6ec-477c-137a-08df56565c8f
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	R87qlR7FCbeAoyL3414nbSyf/kgml1n60wGrRgifDSOJVb+tf1nW7bkXA1fpZ6B2gyDiaMFNaE3CJ8m4f+eJfMl2XabzTGh0uJLXYWkwHEytLxbn0XsdQOmBqQ/8KNEt27n8ZWpLfki0E2Zbbze6G8Ep+GtFgnnUmrpebzqjrzqdaJGX8c054nVFgmnprIDWlUdapayDsFC+3eiQoX0NJTFZTi/KDO8wmOO/wi8Xhl4AIPz6TqWkG2cr4Hst7SZndf/7aXmyALC+FXBNeaND+rm6FntqU8zR21tlFMy/bwTtNq0obVWIrCQKX25KF5afinUvRcAXHV//THAkwiuNsRiuuQET8Tm6eV0d8nm4M/l7fkzT/B2jLP4aaeviPF24pqINwWtLaBBHniIu8hZW4jqqqM4q4yZkrQ3zoPvwVmRlSpAqVFIGVjysY1rdiTFkqWu74nkb16DOnNKVUZjNOWoVBle4YFEi1RZm1w5UdIdKaLEwToGvR4I2ifiyJmHcY3Y/uYLEB7MYoTauV9x7RX2ctHfQ2AqjBiEYrLMzV4h42cPWM0DpsJEWYUlemmxJ5FNtir2qmKdwCsLaf7OT9aTWaamlqhz7UOVZxvtkg1EWq0c1bHstPlnRvM9QjBpfTHolZHMiLjMEad2ASqtZzuhfdVb4FtSP889YAqVFFo5Bb7Ni7yYK0Y2+SPgZvBW1WDIo7blLa214DTlaCEJQYg==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SyOY6GfM0qXZ65iVXPDRpeQU2ERtGf4cYvJc2NfKCquTROwcqByS1ajwaZFKPubIFTT5My3fOP8S0ZPkF9hsrSBrJZ41WI3PA/tn80nMYPrPRhT/ufGONfUDmG9zOnXl+64u/9raWHhprx6ffKzcz4WuLx2QMToNSgxqPhdjWqauzSEYrD+8XRdKUwhHzcVEbirk7WD6UqKHJ7ssm9ZzKvQUMy75ea6l6+lRBtOUPvX8/JIBvH8MdrJuSfOdjpVeIBNy+FDi26xjTxcD9L1WKdatM5j2D/45QI4Ma+uqQn7mzEl4CVB2Rl0IrQnX4dyWnHo8IylAw+Wryh2MBefVewr1Y9giaJ+zUvgbqYmQgI9taYxK2UoXdQcRLF7SHDGrPTXnI5BMEF1c1wqYYvlejthMVHyDWSpOwKJNi7I6ImyPiGIBnu4/tdO1bAeQJHgD
X-Exchange-RoutingPolicyChecked:
	aftMct2t4G0z5yKCg5VqBOqfDAQgv6qfaHdXIjR3ZH/SkAj30M8mY3EJE+wqgTzU3HQDdmFA5pejFzINW3vxsTbvFA1AYR5FpD6T/32iebsLmDIGLmvvP4NTzlqYMtg7AGi+unSlMxx67ngASM3H3tlcpF3X3+QNKDs/GsFILKNZkzvQ8WPQOvIqevFpwor0yz/aDhP3mi874i9Y2cWA9zlsrz1PeFg0QKuWFcLDytZzTawN8W59acfA+k1llOtifauYbtnVCecPD8w2ARwpkqJDstGkhJeQ0sTuNKZHaNrN5LbDeMV1nlLhpligaazk2vFR8DucioNpe//wU0d08w==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:41:42.7675
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62cd20bb-b6ec-477c-137a-08df56565c8f
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR05MB9088
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfX38P/jouHdLKv
 1qkwP+gg2jgXTs7Dch6v0TolMSSSXNsCYW9Ul3B544dPkuhyXRVMz1Gf7QCTjOvrk53ELIb44CF
 7KIJd/PXsifZjeQA8GLvc6bww1IMLAVjY9QvYwbfRKplZ6DkGRBRBs0go9O1u2rnCInt8sqVaqN
 Fe1Ih5YHX7tm0dZPcPqnVeo9ZhtD7VC+PtDhHNr+NgxcPM47DKrozhZCEyOo0N40tcAsR09UWqv
 Eb3id3vfBzfQ5nlnNx3Eg1Cwk35etx7qTzkLrxgbQp76oadfW3Q/Wr2o6iMoLPLtSP2KVTMfE18
 SRCuTqUlEijiS8lK+Rzd5/ftWUkZsdEKxbSQkYrqOSp097pqemr+odpkiXylq/Zu5Bd9qQVY2Cb
 m4SIogbnUJoHxgK++huk1r7/pbNsfupsrnhvh5uCldkKyWkfIlH+/qREx5jH+iMGXbZGmhsWl1g
 /XoSoQeNJWn0UazINFA==
X-Proofpoint-ORIG-GUID: b8bwIxZpzj7-NiFsZ1AaS-a-xjWVlIYr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwMSBTYWx0ZWRfX9tuTh1xD0Fwm
 NbhO6NH+X31j1BjAk02EtAaEeZPClDFvwIAukV6UhKM0heWxx4SVBVDM7ZU3hIlpe55RD1IvmAs
 wAaNZ6F/jtOon/SH5cXJxtUJDx1VjnU=
X-Proofpoint-GUID: BbDYv8Hk8dIoDe8vHPML_Lu3nhUDvaWx
X-Authority-Analysis: v=2.4 cv=asgnmiZV c=1 sm=1 tr=0 ts=6b19f54c cx=c_pps
 a=Sm015RFco05wDkMfClhrzg==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=3haJ9R1Aw3gUfsUHDaCR:22 a=MvuuwTCpAAAA:8 a=EnaVPKxAniinKX0_4eQA:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 clxscore=1015 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 suspectscore=0 impostorscore=0 bulkscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100001

From: Debjit Ghosh <debjit.ghosh@hpe.com>

Add mps,mpq8645p compatible to documentation.

Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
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

