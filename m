Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797174448;
	b=4+lRFd+sncKJaZol4F+4ibHfozAPRAUTrhDxn3oGIzuZ+T2Miuk4F7kvEIv5FLJE1kmc
	 MX84loyNeJnhjLW+N4RKLKPiTaJHoPa2U8cr/JWSnsqcfNkZBuWY7d8RbTH/QgfElv+Sl
	 +yJBkPjNFTQpCW4jDGiixCmfMeSOv04/56TNG0W1Y3ycDlykC5uez1zOFPojatUqON79h
	 vUsiZOcJiL14zE/XXJTcQtGm+CCj2ydWBWAyEsbPPSNqqcwLUcDB+qLoTz5bK+ZyXCwW/
	 +T7iKCfg/oAcZYPP3Rr0Jutwdv3JnwsMkSIV2Jfe7MLQKBA8oB0Mmh6Ho8Hzd9sxzGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174448;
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
	bh=WPl6rqNucK0LPIMVnh+3EO2zw052YbN75uiWvvbg+wo=;
	b=w8fKzhpWxw3KxTv+FQT92lDdxGHNnSlpgQ4pYtZ+v9GmQCKovlw7W352B+Dsj8rJ2Aon
	 RHZKCoux9iznTs6cbPImk1D6GoNO241cQzILruTIGOD4KbKbdbIu2kMn63c14cKMIp//v
	 sghUXpdVtcA23zEDRXdboCnKggXytAwgsY+cb20/wi9jiXGsToxn5fWPChqbFFKTHIwXY
	 CMY01gEnCTlWhLC2g4qGElrhCb8E4Nxfub6TRD0QXlOETEcUtAXIb8GStLfI6BvwcV29d
	 oVN35kBpP98HMhJpe+xSu5qCYnJZMYj72Zj26hCqvvkgwQyER0JK9sOUYd5t7Axt6IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ngrK1sRs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.93
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013093.outbound.protection.outlook.com [52.103.20.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A16606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 15:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A16606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ngrK1sRs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UeC/tLDWXd0J7tI/lxWaow3DFkDX/zTaWBWPCodFntRLLFLZV1gzNCFZOYnIu5Z2CIqyVNvhnLE1JLmmFLltKWflqLMBsF31ogCS0uoYDpWFVn6ikj49zddypebHajGTHy0Kj0Ty8eDNjLpHi0w2R5JfReGHAuUg5qV45F4VSdXVd+fJFYwy/u9FaxElr8fmLK5hC+ZiblweWCX+WXjd6pOkh9j7REp7owOwcFRpeYhxdAJ0ndII+CUXck9mYwZq1T0t7cLjnVemTVv6iwwayKyKsn+CFS3RM0IIatk9rHgk/mMilwdxrRLJdLZKgp93GMm/n4cPaLNs289hhvvSLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPl6rqNucK0LPIMVnh+3EO2zw052YbN75uiWvvbg+wo=;
 b=FQvbA9tGb01I4Gj19eQjljy+miYUWF7w1c8LIgJz1wbAND29V78jAHpxORyYffWWj66PUYCJ4lt+NTnF7uGqAFIBxejgRwgQwSRKXEPqVv0K8avLXR9rEMu88HWOXpXvE7sVO8qbEx+vUHXZ2Wluyd0mR+Z7ypRAT52WITNtJYiWXB7g15IyIqZYohStyA+4UN/RAWT1Mhxg/ddeVRBq4+OLVtcYHeyH3nZndzGjRW0qaYiwrsp+VHXOGpHxLLTmctgUKOjTRMQaTqu7JdWwvH9+BgdrMpX2NofSj9wIsqj6iVExoPgVxsv3Fgk53xET9u4cUgBOMwHD/AjBK+LGcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPl6rqNucK0LPIMVnh+3EO2zw052YbN75uiWvvbg+wo=;
 b=ngrK1sRsJ99k1SvHzqqaeolzHs/ctd5NSs1o76STayeUbjiw2h5mt/Yi8NbXim27Tm4ouQHr/tFmNISbmmbmVpBm/nEARXDva6I50Ps8qZHIdU8h7NQsXqE35pR/nwBx8VoNi+FGJ3oNCyTb5jn5aRcEWbBBG7RS8Ie0XrDYWPpY4ZKjEkMaGTFi7fdiEnBm31O/0HAbCE4fpql5UOnDAbkmuhhlUb1eC9SI3zndRLML4G8pnWRxL10CDDWAnKPCnjzol/m+xnlvp+E/twsFtO03XbMs+C+1EOjV4U74fwqCyjZPdZC2PWAUDRBgzvO2m4fJb9PYNaXb5TXIl4oW6w==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by LV0PR12MB008041.namprd12.prod.outlook.com (2603:10b6:408:3f0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 15:07:25 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 15:07:25 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 09:07:18 -0600
Message-ID:
 <SN1PR12MB2528D7B5ED9D68D0FD57EAEFA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <4fb18a33-6a0b-43cc-8752-e7361b9dcc6f@roeck-us.net>
References: <4fb18a33-6a0b-43cc-8752-e7361b9dcc6f@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR04CA0053.namprd04.prod.outlook.com
 (2603:10b6:610:77::28) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213150718.436082-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|LV0PR12MB008041:EE_
X-MS-Office365-Filtering-Correlation-Id: 527987bc-f31b-497b-e2c5-08df592acbbf
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|24021099003|4140399003|25010399006|51005399006|260925184616899003|19110799012|8060799015|5072599009|23021999003|41001999006|22091999003|24121999003|12091999003|40105399003|26121999007|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?f8mkYRMluJP3FbxrqqkFD5pTTf1Fp3xakoTFsYDRlx5SoV5AOkaKblZICFRa?=
 =?us-ascii?Q?nGJ/oIqFpXbgT6jOYUxtA2Om9SpM7ZIZ3Y07qSfhSLIJiQkGofOKSfLsoLxE?=
 =?us-ascii?Q?LzbQ9bO9gb22TEz9NJxHoTAt/+Vd8+6WEHWY/HlcLYZ0aeL8DqaQ+kWbQQ08?=
 =?us-ascii?Q?zrfGakWZurhy8GEbTW3/eUERvMK3JLuXBJwRBak/XD31ZWWhtXd/XLwFWv/O?=
 =?us-ascii?Q?wpbOfVaxtmpXyr24ZQdWTFxiqryCerlF2qc9foEB3s/X56CjAGOvrG1lwjvY?=
 =?us-ascii?Q?kfSyd+X7dF44Y/sWj7mh0sEYGVlqxJYm2qk7cEU2pt1bXJOiaCaBq4EjrXjy?=
 =?us-ascii?Q?gVqcR6Wuhh7A3qu81WhvUbhNi4RQv7iUMK+n4mFblTZO7TOvkZWCpkHernxH?=
 =?us-ascii?Q?A7KOfd8emCrGMjElI1huq4NvS+WuvIZxLsjJ1c295PNHy8++0U4mZesTlGI2?=
 =?us-ascii?Q?8cavCv3SAJ1vqm4isl5EYXRKpv/9IxHKz81Z6+tJgoDqQJgSF0AyjYxo+1iK?=
 =?us-ascii?Q?mQi3tmCyyetGtIdj50lHP+WMqo4HJuqI58FbMUv4SSyuaUdu4Y1McBIlWA8+?=
 =?us-ascii?Q?DBWLOm+/hVuuwTH6bTsLg49EBFdegZf1HGCIt1cKa120WmA1SQJRWWIfGOIQ?=
 =?us-ascii?Q?LAvaKGfFh/11oWyVQdgyB6AVcZX0rsjWy4MWcWJ7lj2Ihb9tQhcoSDyw2pXg?=
 =?us-ascii?Q?JlvjFWgpGZPnYKXf27pziV0CA65as0Mw0PPhcWyMqAKWRco0FDjvFFaM2gKg?=
 =?us-ascii?Q?gpvZZAX03muSzCBp4Ia3nyEHlZPdwVlO85xXlF6EupbhqArp/9W6VNejN/Ls?=
 =?us-ascii?Q?0AxfAoWAAnDHOqTGGj/1JsBnOxsdgqNyOMiWBkM4mmafdDs191K6bhnXejLJ?=
 =?us-ascii?Q?LVGcy2fQKOdV3E2iA4KCgllqWGD3Smuj7g/cPf/heP2iFuyCvEUWOT7Ty6FC?=
 =?us-ascii?Q?ZflEMX/1FOD27u0jRDjq6M0frvfulcpQTW44tnJw4jofexU48geMsTri+kiu?=
 =?us-ascii?Q?PbGNGBXI4ZzzR1rA0vrKiG0E2eXFyC+LFGWa7xM2tsygRcsNcA9hGYN2O1xU?=
 =?us-ascii?Q?RI8CdJyyD38t7cwcmt1EKdRJAq8YPOc9DXFRKUIhYTEKdC3Mkc+jFRSV6wTj?=
 =?us-ascii?Q?2XwQUtJ1mfS8?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OTnD0XetpQN35R3SN2KyvCM8x9V4y+HTnNjGVXT8uUas8g5UUyPzRC+reDJi?=
 =?us-ascii?Q?SW+6qKoXVVR+In6f2aT0iP+m1UZjKcKB8GO0ZZk3FlDVvIVLo/p8FLA4p3Fy?=
 =?us-ascii?Q?k6gyn2MPtkA2us9ClGopDAD4n2z5pnh1qpG1RaOTQq9FbD98f9oSh8PnhMqo?=
 =?us-ascii?Q?zd5P8iPxjXzdCXJNJKYUqDHLXptdsZzbxLuYmX906GAiJFJ6shlQ3/PAGUlJ?=
 =?us-ascii?Q?ug8YinNnT6zE2tt+fwrNfpemY1YzfsQT01Ej23LvhGY4zXgFoYjHH+5Aqrbq?=
 =?us-ascii?Q?RO1fWSSqXLr4Lfc9Lz7Lx6oJFeM8j3vPXIvHlstV8/p4WEsLkkOO7Ss+uO1v?=
 =?us-ascii?Q?WNskalWFLezbVJ+A4NZEoYZeZtg66YzLXpgdAQjmbisZ5k9jEdjBL9AFyA2B?=
 =?us-ascii?Q?1FAO5czZZ9r1ybWaKqlZpa16ccaStEd1RymNv4ajrC8QDQOna8eZKGdPMUKW?=
 =?us-ascii?Q?zEIoapUvn7Kdy7rNBcmbNIBTvYKBZn1HBy75D/kQSFKktvIwGbOlgFYqWu5j?=
 =?us-ascii?Q?F44XrBuk46SDsH+Pmq21aaI2enwCEEWHNCVk4MOsQKhohlnQ1dosqJCseRwc?=
 =?us-ascii?Q?597dF5xtsF9eCwcrLKqRRZNkZaVYtIrO8w3SpI+mXdCxJNLQWD3Ll3T1LXCz?=
 =?us-ascii?Q?ssirXUn3DIWZ5qB0XuczirFREd17w3/4BlMpuEszQgg5Jhzt3/V6mZnGRiBf?=
 =?us-ascii?Q?MwGPAQMLgtFggC4e5nKxL5SsS5nmHnQNy5S1kcht4vIVCkkwxI9ZUvsUJOpd?=
 =?us-ascii?Q?HnhwZFPCiVda3vZCYi4PoBE8w9zSF79MgS8c4kBLYlVgNvOVJvRd5ix+McDC?=
 =?us-ascii?Q?q8P6QU5UNyshalrj5UQFnsE0p1FfhCdbuUxSAZ4mpG4R0d0AKwsIxW1U357X?=
 =?us-ascii?Q?Pfo/HyzBKapemJJtBo/bqrzN3TEFyLPdifpRJ86gCRyA1oztvsUma6yXQu/d?=
 =?us-ascii?Q?FelkPad/7+rKDVEHL0469XQkeyirEp368uhpe/q6VZlTBZsz6h8ZvzNkDHDe?=
 =?us-ascii?Q?ta+PUIw2so2fa2ji12McQkrCSfy/cO5dHxAQxOVbkrBWBHQdOeADAjHTmZ9r?=
 =?us-ascii?Q?VReRJAURce7+cv7dqxgNmnlxSk0TwAv2XaPP09msuy8DVSjK83AFfCKCrVJ2?=
 =?us-ascii?Q?y6dwwZyp8QPNChjLn5cTSbxBNZeNXXr6VVowgUrsOp2cjtXgxCcbjimMA3Q3?=
 =?us-ascii?Q?WIM+WLdZEwIVTa6jfOPJub+LDIu8obeot32au2w9fG/lQ8bxTc7OAVgM4ynd?=
 =?us-ascii?Q?AwH2a3veOLshHbVi552ioQye77aWbb+ZmtYDJ/0XJA0xst+EQe+9OgA2w4l+?=
 =?us-ascii?Q?5zuAssx90PhGm9zmfv4PPRFnNdzi7wrESO4JELsI2M+vRIDOBokYq3Igun6c?=
 =?us-ascii?Q?QQPcL0d9y/eIamwWD9h8fh0LcQFjNb5rhihd9lw3DRTbeSvZ4g=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 527987bc-f31b-497b-e2c5-08df592acbbf
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 15:07:25.4380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB008041

> See below patch, to apply on top of v5. At least according to Gemini,
> turns out the fix was quite simple. Please test, and feel free to append
> to v5 and send as v7.
> 
> ---
>  drivers/hwmon/razer_pwm_pc_fan_controller.c | 18 ++++++++----------
>  1 file changed, 8 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> index 3bfc58beea01..502c3b9a3da8 100644
> --- a/drivers/hwmon/razer_pwm_pc_fan_controller.c
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> @@ -24,6 +24,7 @@
>  #include <linux/hwmon.h>
>  #include <linux/jiffies.h>
>  #include <linux/module.h>
> +#include <linux/pm.h>
>  #include <linux/usb.h>
>  
>  #define RAZER_PWM_CHANNEL_COUNT		8
> @@ -420,11 +421,6 @@ static const struct hwmon_chip_info razer_pwm_chip_info = {
>  	.info = razer_pwm_hwmon_info,
>  };
>  
> -static int razer_pwm_suspend(struct hid_device *hdev, pm_message_t message)
> -{
> -	return 0;
> -}
> -
>  static void __razer_pwm_resume(struct razer_pwm_dev *d)
>  {
>  	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
> @@ -433,9 +429,9 @@ static void __razer_pwm_resume(struct razer_pwm_dev *d)
>  	}
>  }
>  
> -static int razer_pwm_resume(struct hid_device *hdev)
> +static int razer_pwm_resume(struct device *dev)
>  {
> -	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> +	struct razer_pwm_dev *d = dev_get_drvdata(dev);
>  
>  	guard(hwmon_lock)(d->hwmon_dev);
>  
> @@ -444,6 +440,8 @@ static int razer_pwm_resume(struct hid_device *hdev)
>  	return 0;
>  }
>  
> +static DEFINE_SIMPLE_DEV_PM_OPS(razer_pwm_pm_ops, NULL, razer_pwm_resume);
> +
>  static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  {
>  	struct usb_interface *intf;
> @@ -538,9 +536,9 @@ static struct hid_driver razer_pwm_driver = {
>  	.id_table = razer_pwm_table,
>  	.probe = razer_pwm_probe,
>  	.remove = razer_pwm_remove,
> -	.suspend = pm_ptr(razer_pwm_suspend),
> -	.resume = pm_ptr(razer_pwm_resume),
> -	.reset_resume = pm_ptr(razer_pwm_resume),
> +	.driver = {
> +		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
> +	},
>  };

This solution is a bit questionable, since hid_driver's .driver member is
documented as private in hid.h. However, I tried it, it does the right
thing as far as I can tell, so... let's see if it passes Sashiko
at least? Sent as v7.
