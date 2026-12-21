Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858244;
	b=Yxv6Q1Bl1kjhwo9qIyR4tP3KTt11RclUp6yXIeRg2ct9KEH9Rq4gKlkNMoPY1+6DVTOP
	 1Mw3OflfzD1TwTSCRfqq0Y9Uo/UxfgHQ/Q8QaLg8xVM/VoHYFJQhaPrLmxlN5EUAGMnLw
	 t4VNJ98NmfmTuG/L85k65kW0907LImT/cHB2q6WKL/qD5CukO1U4qZi5JdUZTHa8UK4f8
	 s+lkHvkw9BmFG9Yi28pJX8rJs71cP9Y0XuiT+jwhvXJu858X9W2vu/OTAm74LzC9bnFQx
	 DMYzXa8xl0Ilh7aFOkSJFLGF40ZydX9u+kFNUeO6LIrtEBVHivsRqMsADf+rzlmhJGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858244;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WP03kgHrUJBtpgOHCA5wDFZ5N+kmixs7ScnHE/bPWfI=;
	b=U0lmiI67XMsZUyapFxMWbGek9VE87xjtjkeqhm9PTupWFWCBh10h4JoMLYbqHXYYFmIf
	 YfcCA25Yv0oXeqoaiHFrxUR7i43cJv3ZQkoeSoOIvuJ519z/wbP4Oqs5EDkFn7ue0+lVl
	 K62IZ4HmXM8EoP/BMA/lhU5yJRiJsmKx68TaN6+ouIqv/zQ/B5HNwPvNAR8P505KvxDNF
	 4w69WBxGXTQoBYUlcBQ+rATsXoa1FUtOBRFKGtsa6+l76CUgTCuz0yZ5Yq8SxVdJEzYB7
	 IKwEM6SyEAQ0/Q7mIRtJk+GetJCbl0JFraiMvReg2Pgvri0TRgUu/aiN+cNPsRfoSqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Y2LjbBye;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.74
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012074.outbound.protection.outlook.com [52.103.11.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90BE606A335;
	Mon, 21 Dec 2026 13:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90BE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Y2LjbBye
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X32cNvNY1svQDLaHnCDjkQqZ6es1LxjB2VK42G+GKbK5wxyneqzqHsR79Hi+YVcdz7DDcTqtQ7TE4SHuTdTo8+Ri67yrgO355Z36515q/XKuu/cVz6+dykL0saFCKS4EsA+fvlcqS6qbXTKZNiXb4S9cdzHsnzbCI2toTNyQJojAnQuWdnUVcpM3ipXb+R3efCSHcCAelHYRbfGQp5LUctmJurtfMhoGDWOaTetyr058IQ7hBFUNVdAVDGDmqHmQLzmI4cNgDkBmzfCTUE3/nWQB2wYoKWFyaYnOJzboHpRcHJdCD1dBeOiKmq+lgF+d0ggZF22Z1UIA3lvldRBcNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WP03kgHrUJBtpgOHCA5wDFZ5N+kmixs7ScnHE/bPWfI=;
 b=nvyHJtHDGfkX7kNx3JqqeGeK+XcMQZDOOE1ecPXIeXD8XkprJrDkCogXa5UdOAPdomb199LBRR8IEvVUCQMzXR97c4JGcrguU3BBu86TMAKO4pY9ISf6I11OgX8CwLOF7bBKxzVmwFAdyskkN+zGTMv3cwhnMOula7kisD6iRYr9ypBYD4gOscsUxL4MxHh8+dVFQ30WpDA+VGY4eyza/J1Tr+tN7N+7vax8pujqUtsvrNK2Ix5AvfEVa3z8maEO4/+dTQWpDndj6BjSRn9U9jSb4E0u3vs7fQnCgbt/1ZG5qthuFLLk7cjBVoh0ESkUxt4XN4ABqvxToRZOjYpOrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WP03kgHrUJBtpgOHCA5wDFZ5N+kmixs7ScnHE/bPWfI=;
 b=Y2LjbByezvXBQZVVQOsqLmX9WmPuXwVUfpJc4E+VqlzYRXP2O//Eey+8y+WTRFX8j+0gO+Dwcm3XcjALn7GsxisYcI6PHECnlrzkcPHO93Bmf18KyU7tEf4LlrxTP/MJuSyQQXNr/1JmVk3ReVvfB2ck4sY+ew77Ss3Ch7+dt03Z2RW+BCF3/aoCUCiaEsGxYTivFfRyqiNP4noDTWLzNiQrwdD8ttaS9zEhI2VdQleKtUhLBcHhGYYVdRjiK7e+Hc8KZgsqYguoaaaMnow6vp3FfIDdNmOfG2/2fP9SHCqv1zq6JNloMHTWXEiUyRHKC4tCqa3vvws7nCKOTjy0Jw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by SA6PR12MB999200.namprd12.prod.outlook.com (2603:10b6:806:450::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 13:04:02 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:04:02 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 1/2] hwmon: add missing MODULE_DEVICE_TABLE(of, ...)
Date: Mon, 21 Dec 2026 07:03:47 -0600
Message-ID:
 <SN1PR12MB252859F27BC5DDB80EDA344BA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB25281AFFF52F34DFB602BC02A5592@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25281AFFF52F34DFB602BC02A5592@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0P221CA0029.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11d::7) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261221130350.193029-2-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|SA6PR12MB999200:EE_
X-MS-Office365-Filtering-Correlation-Id: 46adf3de-df61-4069-a6b4-08df5f62e257
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|21061999006|260925184616899003|24021099003|24121999003|15080799012|22091999003|23021999003|5072599009|25010399006|19110799012|8060799015|8022599003|26121999007|440099028|3412199025|3071699003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?zuXv0AqtVJyGoF8NhTsg1bLDzxGm5VQ4zjgYeHMAHSc6CD3gC285YjZwoZas?=
 =?us-ascii?Q?CyPRKgRrrsKVVEQwQ7uDcDeQ4/gEz9d2hyY4NP1fIMQV3gGHBY4nzFNNQLaP?=
 =?us-ascii?Q?AyECUlOFbBM2nXgw9uYdTZhPvWJaNzHCepqntEMnD7hbUBO7v1MW0AKpshQf?=
 =?us-ascii?Q?UXlbb97g+cntYaGEBbNxskOaHCQmWsdofM/xgaixubqy7h+5wWdcw5x7R9wy?=
 =?us-ascii?Q?a1l5nEGxxVG6ZUhlIoZ58mTKR5bQRLt1uT2/yF3yotF0qDifzUD8GVyE7amt?=
 =?us-ascii?Q?M9KAC0gdStek99UmTXiT6U6AmhoKgEVbumTOsoWqzSmCCAFyeZX3NkAsor3n?=
 =?us-ascii?Q?DOl6wogd/1o1wgkumAG/Xfurbl2YmNAmDzWrj7uuALqCiADvDx/wHzVxD+ME?=
 =?us-ascii?Q?OPJlzTHcAAp8p1qkc28eFR7zxrjk/SVofaXP/xt1QOcknzRWHGsXPnIS7aCn?=
 =?us-ascii?Q?2Nrg9mdGsN7kd+zVPBXqFu2fS8aZURow2ttSX36LVRskvzhlaDVOFqo+PPwD?=
 =?us-ascii?Q?3cJWvrRgjWXelfg9jgCmNCJeB6GyHZm64dOVPvMbf08TBrBMPmOP+OpHBSVA?=
 =?us-ascii?Q?z6DDRk4mkwhoxggRdllSBvGmMqyT/Cx44Gxrp/4441zXHzl5gV6bttN14EmE?=
 =?us-ascii?Q?BzWDM4d4yrJhml3FdAhiCv3kWdWyhvZMgWmcbpN6P2LcQgTbj8QYJVuYfZKn?=
 =?us-ascii?Q?Zt7RXE6GMHKmzlhWkkhNX4tdCoR1hkQgMvtE1TE+YTvYaMOR0evu4grLitF3?=
 =?us-ascii?Q?F/tSEIG4eCMJLvPrO2bnHy2HedLn8iXGUAsMsUDJyonLWd0SskvPWn65MqGR?=
 =?us-ascii?Q?37xKce1FvjfxzefRV6d9q8+br7onkhpvRT4/z3g7f+szZ+TqFXYiBVwAFce6?=
 =?us-ascii?Q?oGCXE1FrmqbpSAdVtnoQgA3TuujFOg6eTID4JfWSaxc0rmGgesZhWvC2uGEw?=
 =?us-ascii?Q?S36UGdsnt+Y+30xfQW1JWicYpCuyYeJT/JjPxn7gSSzuDs08oq6y5VgnQt8m?=
 =?us-ascii?Q?a/Gm2/fIGJQsEIED9jQ1wZI+YBBZ5SlPDBpnh+8qcz1SGbcud0R/sWC3L58F?=
 =?us-ascii?Q?syqIP8SRczk303jmKOg5u4JGlUJ2LA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?buud7aPh9P88wTrZoz7Q1LfvUKeWPnHefjlh6SZk4sNy8o99EwF84OK8dqiX?=
 =?us-ascii?Q?meyiKuI0xW2dAsqRD2Ce8nzWaMTEMxlOlDNwyxmZZx6AOsJpYwoSa65NN7Kb?=
 =?us-ascii?Q?RjHZxAfvflmwsCJPtK2/JSMVg44EcTbreyumcEvCGCx2XJlh+1XGFs4JUMdK?=
 =?us-ascii?Q?AX5jdJQP2YvlpHE+Q+XpqiiuJB18b1MuMh2BoeXIVMtcQCEOsktCEAIlNdPv?=
 =?us-ascii?Q?GwqmzcJy0Kxvnpb8TZzuNZGY7jnn+mcQSYteBY1Ayzlw/ey9odk96THW+avO?=
 =?us-ascii?Q?1y3pxdYgom7Dh9doW9B4212uOi2ebm6H6XhVqkCmnwVq7WFUKJAzulHRrDYM?=
 =?us-ascii?Q?/lID9E66xvJKXvIlPcsl//dyGbPkfZKKFjSnUO2iMbDHEk+gD+rqWNSuqTHA?=
 =?us-ascii?Q?mbS3rTgGFc3Fneio4bwVfKXE0a7sNBdkKaK9LPZ563f6v2pzgxLrkmVs2OjG?=
 =?us-ascii?Q?RKxkmtUirJeTJeozcsEIaDrAhoPNEYP5p2dilBpvEdC/PgShrIfgk5Z3i/ju?=
 =?us-ascii?Q?vS8IHYMiRM60ekTvOjc/lTETyKObdRO2QuD76h3yPkOf6A0ZWabIvumZ1N4N?=
 =?us-ascii?Q?DA4/wGAP+8YHRsvp4AQSMSQimQWZmvaGXMqJ5mizHtgTpZ2Sx+ld7bsHbmqD?=
 =?us-ascii?Q?2yTqhZZJK7HTjmulid81BX3mh/ST8MWJ5jjZxralpaj1VID95+TjVRrqPPoh?=
 =?us-ascii?Q?G7EHUM2meLO8+IaVtDcXIvhKhJRmevUzvZuSLvAc2S1w654zixSRiG4JiuSy?=
 =?us-ascii?Q?d3yCGhJJ8rfjhgpvPdmogQPk8veTOohJcZP80w+97gHXo3wjqG1tqDY82rGM?=
 =?us-ascii?Q?mhGHg1PvMoK7hrtt7Ho3lPkioPimonwgvsL2FrhJqpBR3VpyLOFhM40olE84?=
 =?us-ascii?Q?i4L0dxAd8WPiPSeUr8CVRTe9iWyLbjnw0Sis8HcP+ibplAyqcaZPXhL4Jr7h?=
 =?us-ascii?Q?3F633izCfRM1FB1YzRvNkzgFs4JHGSfc63yNrfu5o0mNe9rokndRuWqPaX4O?=
 =?us-ascii?Q?mol5bb9D75i8iskyAc5kN2uVv7XZV2S0nFnMXoPf8wwY58j4JU+Q2NdlZTYJ?=
 =?us-ascii?Q?dvtjQf23CKXQLLwuxzW4l1AMkCFnPOqJKDiu3BT0qEgzRF4+7QwqON3Zqk/B?=
 =?us-ascii?Q?05XYiA2OjMzVV3RFlMLpLm7Dp5kkkvPr/9YNErpVFSI8GUqpzwge7N1YjHKp?=
 =?us-ascii?Q?DTm+wrkte/wWVPdviUqT8GRGC+LTmIjWxOPebeqr1hSMtd7k0zAOyQRubUIm?=
 =?us-ascii?Q?sOJQvQoW1HLIKIui6GMhqy1bfOj1ccOyRfXIcdpNy3d0IJLpvFOjihYV8L32?=
 =?us-ascii?Q?ODHwBcO/mjQCjl+G1HNhmxnx8r6oC/G9Bl7JEqiq5HbeWTm/k5mIUbSsTUqz?=
 =?us-ascii?Q?/ECPOsEjPsr7zqUWzJPr34AIeK8TQM7elle0/NsF1ze18oqI+w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46adf3de-df61-4069-a6b4-08df5f62e257
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:04:02.1782
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR12MB999200

Any driver that defines an of_device_id table should
export it using the MODULE_DEVICE_TABLE macro. Most
drivers are good about that, but these few were
missing it.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
 drivers/hwmon/pmbus/lt7182s.c   | 1 +
 drivers/hwmon/pmbus/pm6764tr.c  | 1 +
 drivers/hwmon/pmbus/stef48h28.c | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/hwmon/pmbus/lt7182s.c b/drivers/hwmon/pmbus/lt7182s.c
index f8971a786f25..3bb00fbc9436 100644
--- a/drivers/hwmon/pmbus/lt7182s.c
+++ b/drivers/hwmon/pmbus/lt7182s.c
@@ -177,6 +177,7 @@ static const struct of_device_id __maybe_unused lt7182s_of_match[] = {
 	{ .compatible = "adi,lt7182s" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, lt7182s_of_match);
 
 static struct i2c_driver lt7182s_driver = {
 	.driver = {
diff --git a/drivers/hwmon/pmbus/pm6764tr.c b/drivers/hwmon/pmbus/pm6764tr.c
index 613654b15b4a..a97901d5fb14 100644
--- a/drivers/hwmon/pmbus/pm6764tr.c
+++ b/drivers/hwmon/pmbus/pm6764tr.c
@@ -57,6 +57,7 @@ static const struct of_device_id __maybe_unused pm6764tr_of_match[] = {
 	{.compatible = "st,pm6764tr"},
 	{}
 };
+MODULE_DEVICE_TABLE(of, pm6764tr_of_match);
 
 /* This is the driver that will be inserted */
 static struct i2c_driver pm6764tr_driver = {
diff --git a/drivers/hwmon/pmbus/stef48h28.c b/drivers/hwmon/pmbus/stef48h28.c
index 6aa536c37c75..4fd21b3a0885 100644
--- a/drivers/hwmon/pmbus/stef48h28.c
+++ b/drivers/hwmon/pmbus/stef48h28.c
@@ -56,6 +56,7 @@ static const struct of_device_id __maybe_unused stef48h28_of_match[] = {
 	{.compatible = "st,stef48h28"},
 	{}
 };
+MODULE_DEVICE_TABLE(of, stef48h28_of_match);
 
 static struct i2c_driver stef48h28_driver = {
 	.driver = {
-- 
2.53.0

