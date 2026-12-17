Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477827;
	b=Tsz7R8RkreE/5sY7chzwiC7RlKb/kxHUhM0GJmgr34ZjR+G32ZZr1GsiNPeApiwU++gv
	 ig89cVDSbT3IADp2xmsUZF/g2qQ3Nqy+n4kaWtKAD/Pjhn7NtxJJt4cofC21BV/J6PTH1
	 5L2xl7zIrBIEdKdgUKSfiqtJLbhWz6LmlyO/iR8GKHwj3haQ0Ss3mIfCjhtXhG+XxgDRc
	 wOh2suN15EJgE2pqXjtXwtwjINIDCInhswMWbvrpexkiGDe4dkDx+HXTvBAQDv8D42q0+
	 AMnd23Bc9ruAl8A9prkHwlr8qVJIzA3aDTJ0Ri7kIbVWJfzUi+iMMH6u6Xv+zLLyusw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477827;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=13q2+JV18oXw1Zjd9c1nKGpdyqcSl9qb3LZ3bPXqoq8=;
	b=djWXyirn0s9GFlCynqfZuyVt8FXA+FHrJM0RIvlxiDUaSW/L50J06y7Bhk+TCraX+wNC
	 CWWdCm/Yj/qmRy5+Y9amrU/sm4b7WAJ3AMyztg7Knys3faqaE+UZF+6GRoQjtj/vZ70xc
	 WHL3cIVDkm+kFggS1lgC6c5/K0jCk1KzuDpR2i30W7pMbd12XReng0l3p4nWwLgRkQ2yG
	 zx+M0a6EJ5llDQziyVeZmPPsRasd/ibhd0QbQ9ZEYs43KJIBN+6yhGPtfVCYwnEGc5KnB
	 MSjHJYK1jOCibZ9uy0oBcvCVskX9IBNG5sT//Kz7oodNjOM6K9UeNgG5uiDZpnhiNCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ERGC5r0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.72
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011072.outbound.protection.outlook.com [52.103.23.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E09606A31D;
	Thu, 17 Dec 2026 03:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ERGC5r0q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x9oM9UmL7twR8L77W6GWvgBW3jP9ZdNQM7Aa/AgiKif/Q28pYgwWo3oRSvWHokDjlac4woMpam7fa4C62eUU1QRe+4pGX3hDYkJ/4sJ8hm4odSFbMXqU7+CiPPDYucOAkhJmiTnLZIOf3k1DkRW1LefFi2Ox0dyyJIfiX4tGczLSq5jlGgjDKPC1ZOC+QgsIo8U7jFXkJq1Knde30vATs0VOxejUqjB5Y8S3dPz/nYzbNx+22VPxyCpwX7PoJWLXFrNZL0N0nVuy2TAge+qIMqDZdd0bqoTkL35u2oy9aiB8/xKEPNMUOSKBow9pcisU4efunwT/tiRmvmgFlnlbnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=13q2+JV18oXw1Zjd9c1nKGpdyqcSl9qb3LZ3bPXqoq8=;
 b=DeuysFOfVZEUm8LHP7HuKpZpvBVYAYHlF+Rt0D8jxrCGguTPVNNP6yh66nytVAyMSY0XwcpRd5mLQjFdAck89d8zjuw0v1CeYphhopKezXC16VT/HpezeFd2lnlbShYvboR8Ttm+hnuWu/BcOJM0/CuOGUfMwPvpSt2sHGKyuq3ElVo8Y3b5EBJftea7vCU87BXyzqnRpZuhUyc4bm+UsOLiuDmO1J/aOwgcCwx5R7r2+WIgGw6HTlx/72hwMC3B7E/HcR4nzwc93jdAFtNLEjuxJ1dfQchSJOWBjHqeVOCJpjuVnvUkTrWrf9XEDFWJJQ179RbqiLOV9KSXE0y8uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=13q2+JV18oXw1Zjd9c1nKGpdyqcSl9qb3LZ3bPXqoq8=;
 b=ERGC5r0qUR6aQFZLPfekWXkihpsaS/sMVBWrZNWDhIsE1UM/99yfXzZUjWdBy+bVmMjlSBPuiZBQVRhfLgkNzysXzzTtyuEOG1EN6N+TffzGl8GfExEwRo8E82bDft0z20DbAQAErV6vpXz1i/qt/L+FmcrzNiXQDeZXukvigEZolts89YmDiQZBd+jhv5q4eyv/MwjvsW1nCzrlE/a0acEEwiKIjK0FHDRh0jnK929MNQtjfaB/v0XQXEPJl9UsSCv0WbTbZP4pc9Di1h5hO1EUwGmy9EMWLgfufJpMO4uf4mYLMcKVHV6xOzRl4C6MKC48ptQIyznasAKJYn7mmw==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by LV8PR12MB9642.namprd12.prod.outlook.com (2603:10b6:408:295::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 17 Dec
 2026 03:23:44 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 03:23:44 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH] hwmon: kfan: don't build up channel list manually
Date: Wed, 16 Dec 2026 21:23:33 -0600
Message-ID:
 <SN1PR12MB2528EB625BDA1167959002E5A55D2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR04CA0067.namprd04.prod.outlook.com
 (2603:10b6:610:74::12) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261217032335.264180-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|LV8PR12MB9642:EE_
X-MS-Office365-Filtering-Correlation-Id: 68adfd6e-735f-47e4-dff1-08df5bed27a2
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5072599009|23021999003|15080799012|24021099003|5062599005|24121999003|22091999003|25010399006|4140399003|260925184616899003|19110799012|8060799015|3412199025|440099028|26121999007|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?X4KSxQBaGzC4297RNVQIQwtT6st9E0hokNqigxhdrbi04UAYEAuFl7Kz8bXV?=
 =?us-ascii?Q?FjUFVVDomZijk3Ofj52V++4zCirSW7B1X5kg+n6FvBTv+SkXebtQj+3l9GBe?=
 =?us-ascii?Q?f2dRC6g72/IGiWQhiFwJlKMYQFyU47u/uNxWZNgsnHO9C+Y/Vl52+wkd3YR/?=
 =?us-ascii?Q?V55iM9a34YOirQghQr2wskQQLcYkRW4OMRkZilk1jIfFdwiiFvxekE54oR9H?=
 =?us-ascii?Q?gFHAE8K0cZpl5U3aGYBeHcz8kIUIetyDYYFkejNHr0w9XZn0UIIWixRzLAbh?=
 =?us-ascii?Q?gE89pjDXTPvjDaRnY11I0coXn3L4PUfAWh1PfU0cZt3CBkVw6hIpokDtRtfx?=
 =?us-ascii?Q?mP2CMiRezeo9TpI9l8Bt593HE/4Mqdx7Tpyv2U+5QDB/omj1NxdOzFP+uMLd?=
 =?us-ascii?Q?rrFFg7seYlF2risLm966u+29Qyx0suJ6Xrdr9RrLovpEt1+rJCzDwqvZJbIK?=
 =?us-ascii?Q?XMuEsgLx+hwG8JMXet2z2O3IgcXretCm4MkDfA9RF8B5fOzl0Bn6kAG/Tmhy?=
 =?us-ascii?Q?MKGikyTCmkX1HxM6ZqiFJkPm44CZ/yM/0MFDiDj7yJAOY/h7lyTAw8J5Aw0f?=
 =?us-ascii?Q?qi1XdqKEFzopaNhIjoF/7vKc1Lfywf8SKYeT5DmwATZl/X5Z8pg8FHw/zbtl?=
 =?us-ascii?Q?o/VIjbY710SeatSd5/6zlSkaGJngJPekvQb5gwTBMWBAcgi6O/18j1mQdKPT?=
 =?us-ascii?Q?yzivX0T9rP2jGeBVHWWj57a2v+TCvyNkjDEtueC63XMU8KXY253AZUN3WGk2?=
 =?us-ascii?Q?MFc9kTLkgJwRX61c03EKk7seG5+hc92/hDUTuH4NAsK0A6+nXA9XWXv7sGon?=
 =?us-ascii?Q?PFnyBj6iyW8z3OGX0XUIWA31aAhVNOeSFdkghquhQby76PeH702Z+U0OJBRs?=
 =?us-ascii?Q?Z7Fq/4gKO5FDeBQH6H7wVQgFIyQAzxInmfjdpopANxZ2bPgBGWqx4HbsVR5P?=
 =?us-ascii?Q?2H1XmxALt2q+RrCuGJXSyJDum6cxObTuno0OBpuRiEfXu/DsvzuYjxsNJJ9z?=
 =?us-ascii?Q?wQEf8pOqwzAlKKtKZvjxqovwB45ASKMxK9nZNh4IneLWdEoSsPF9hJXpcnGg?=
 =?us-ascii?Q?LdFmY5SycZnJOPtripFi7jmOEgIrST/sQEN+yFLin5K4k4nNqaO7nnaDKF0C?=
 =?us-ascii?Q?8k54HdUATsAW?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hd9FuUunHOiwePedyGMdOr1dU8pyBNNe51Nvaa6/AQ/8ydrAiBAErHVKRJAr?=
 =?us-ascii?Q?vNTLleAcYdlqm1N+I61l8FRE4I1ae1ZmOt3EVcBKjML4PihLu8DbngwZ352R?=
 =?us-ascii?Q?UlPGZHfA+4R58KS/RPAmdTQASk5g+Tqoni8v3+GHUCPfQ3RtApsJsKHIUA4k?=
 =?us-ascii?Q?29dhNsX4JUazYGF0cn3qtsMfaKuBz2e3RIN4mcQgQysotYKNYEYcRE23Rr2V?=
 =?us-ascii?Q?0BuTdKVEfltWSAfViotkawdu+jLo4bEaqIQvDMNvknVtZL9N7N6Xo0nIH6Td?=
 =?us-ascii?Q?7wpETJuqNFZbc34PDFf7dXna1xCtG2llnGg/0Q2h9njkELmioYxxYTxwm7do?=
 =?us-ascii?Q?DOwt8NVvGBP4OLp/ie2wUgI47XBKbLPdJs3EUw0dRJC/H8jBiRBsf+v7sYzv?=
 =?us-ascii?Q?flRmdnluDB6sOp1Psfy82SuzJoFAHffIRpINoJxbwXcSqPXfINZV/fo4VRV4?=
 =?us-ascii?Q?CTtLqh14kEwiG49dDZxO2K/YH76K6o0gKRGe4ga72NDBRIErwt0j9QTAhJJi?=
 =?us-ascii?Q?8jrXd8XsjTwtJzHz3rrVXLzyw7nRR1KVfyovT+h7LQlNiQCg1V3D49SRFj6o?=
 =?us-ascii?Q?yF272NSPS9G7GknIkKQxF5MUwka338GJG3YhXlIszcFLS6+moDBfKGRj8n7H?=
 =?us-ascii?Q?bRzhueU5QZIFPwtAzcVdaKNDJq/l6IFbq4bNBsqA00bbe57wh+RNfOc6kzKV?=
 =?us-ascii?Q?Gux6sj7Bwd0XY6XWR1gCgLGpLO67UPoJSBKEilQaVB6c7035Q2ziZo6cvPUa?=
 =?us-ascii?Q?gIo8q57ZaAvuEMQJQB4iGx5LTfLY07v9pDnLubXFg94QJLKLUrr5KPz4sSvZ?=
 =?us-ascii?Q?QVICla4MpExQelxOJBmzivlxFFddLPaHWf1fhOfWSqZU8TO8k2QrTGpsqq1p?=
 =?us-ascii?Q?B5v6igKC5nn01w6R0L77qtU4Ts0WiHXc1OyVMMQo/IgmQEpc9QaNv/PcGEjZ?=
 =?us-ascii?Q?laJzrVf/x7mJ5Om9kIMMWRA3HbbW81LGVtHExENqiMnKu/w9UpCZ68KXuELG?=
 =?us-ascii?Q?lU9Ur/U1GAeUXYsvBo2T/t6+omzLzyrsLVcCIqFj3nlrrN8uDVm7rfySM7TV?=
 =?us-ascii?Q?mJPlE/gR3rZwKECXnDbondEjhZKlh7p25LIz8jhyxjjYVNZb/Zfa4HA3Q3Iv?=
 =?us-ascii?Q?5bpRJ+aBDZRfiT0tQ1NuVllA063OAns8Rst5Px3A1HdpUGR13mrJD6rg1ePy?=
 =?us-ascii?Q?D6D67YKgM+1Jdk7IAmoLNQj/S46TJ3HMqwJEPpdAuH57fki9zz7GOMMo6vfD?=
 =?us-ascii?Q?dinn+MdiYF4YuQeNNgupmSHDmVQH0Xxs2fzey12HwUgLk56NIc1FMgl5VJCQ?=
 =?us-ascii?Q?xinbJdCRl05MY8OGmWkAp07Ddco27KRb2xLuvhXgbC32yGRHESHBP3VAhUsL?=
 =?us-ascii?Q?0jD9s6ww+vKUP1PHQbRJlcVM6m8lu+ZsPzA9JE7vaeiI9sNfHQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68adfd6e-735f-47e4-dff1-08df5bed27a2
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:23:44.6603
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9642

This driver wants to conditionally set HWMON_F_INPUT on its
fan channel. It currently does this by manually building up
its channel list, but it's simpler to define a constant channel
list and conditionally return 0 from hwmon_is_visible.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---
Tested by compiling.

---
 drivers/hwmon/kfan.c | 41 +++++++++++++++--------------------------
 1 file changed, 15 insertions(+), 26 deletions(-)

diff --git a/drivers/hwmon/kfan.c b/drivers/hwmon/kfan.c
index f353acb66749..89335899680e 100644
--- a/drivers/hwmon/kfan.c
+++ b/drivers/hwmon/kfan.c
@@ -31,14 +31,6 @@ struct kfan {
 	void __iomem *base;
 	bool tacho;
 	bool regulable;
-
-	/* hwmon API configuration */
-	u32 fan_channel_config[2];
-	struct hwmon_channel_info fan_info;
-	u32 pwm_channel_config[2];
-	struct hwmon_channel_info pwm_info;
-	const struct hwmon_channel_info *info[3];
-	struct hwmon_chip_info chip;
 };
 
 static bool kfan_get_fault(struct kfan *kfan)
@@ -150,11 +142,13 @@ static int kfan_read(struct device *dev, enum hwmon_sensor_types type,
 static umode_t kfan_is_visible(const void *data, enum hwmon_sensor_types type,
 			       u32 attr, int channel)
 {
+	const struct kfan *kfan = data;
+
 	switch (type) {
 	case hwmon_fan:
 		switch (attr) {
 		case hwmon_fan_input:
-			return 0444;
+			return kfan->tacho ? 0444 : 0;
 		case hwmon_fan_fault:
 			return 0444;
 		default:
@@ -176,12 +170,23 @@ static umode_t kfan_is_visible(const void *data, enum hwmon_sensor_types type,
 	return 0;
 }
 
+static const struct hwmon_channel_info *const kfan_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_FAULT),
+	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT),
+	NULL
+};
+
 static const struct hwmon_ops kfan_hwmon_ops = {
 	.is_visible = kfan_is_visible,
 	.read = kfan_read,
 	.write = kfan_write,
 };
 
+static const struct hwmon_chip_info kfan_chip_info = {
+	.ops = &kfan_hwmon_ops,
+	.info = kfan_hwmon_info,
+};
+
 static int kfan_probe(struct auxiliary_device *auxdev,
 		      const struct auxiliary_device_id *id)
 {
@@ -206,24 +211,8 @@ static int kfan_probe(struct auxiliary_device *auxdev,
 	if (status & KFAN_STATUS_TACHO)
 		kfan->tacho = true;
 
-	/* fan */
-	kfan->fan_channel_config[0] = HWMON_F_FAULT;
-	if (kfan->tacho)
-		kfan->fan_channel_config[0] |= HWMON_F_INPUT;
-	kfan->fan_info.type = hwmon_fan;
-	kfan->fan_info.config = kfan->fan_channel_config;
-	kfan->info[0] = &kfan->fan_info;
-
-	/* PWM */
-	kfan->pwm_channel_config[0] = HWMON_PWM_INPUT;
-	kfan->pwm_info.type = hwmon_pwm;
-	kfan->pwm_info.config = kfan->pwm_channel_config;
-	kfan->info[1] = &kfan->pwm_info;
-
-	kfan->chip.ops = &kfan_hwmon_ops;
-	kfan->chip.info = kfan->info;
 	hwmon_dev = devm_hwmon_device_register_with_info(dev, KFAN, kfan,
-							 &kfan->chip, NULL);
+							 &kfan_chip_info, NULL);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
-- 
2.53.0

