Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796827867;
	b=Ut7IlaaKXMhKUgKIo2pWRPzpZ5CKnLBPoPmBW1lzRuoFwngc6QRerMDk7S6QWWLhEB8Q
	 va631f/Ee8lqrBxqf8BTjjGnQFjerHcvt8SyL0uN2dR8o9YkKXK7X+DX4bhO2xoxSxcM5
	 Iv5en+Kew3aVYN4xNfN0jDrV4AX2oJ2cxYfwq+RFXJ67C+Ctgcwlr8Rga/RU+Ta0omqTV
	 EIGSKW3y7Qz0W7fZ+aLIhNe0S6qUDDsrAj0cs5yx6Te0NM+LzqPa1GHtbNIhVUutsxjmK
	 OI7IpfeWrbl41OVJYGl7KFpzauHuNaqwhBlS9zi7b3n3wcYx5M+hgFv1GYFDsehjInA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827867;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cDaZUedDN6nNiO9ggdavFGBwhzzTSN8l4tsf9662YM4=;
	b=ZzWO04P3MMx0/TWWtSo4gTKnVlSCz078CLT/OjqU0ZL3gv5vn/kPsOfi3ao84cfRTro6
	 6jRv95P8t0TdKAVnUDbmk7gy4ULg5c9hdJaS3lFm7KPcbP+1u+Kc16nrWb2M98un8oFQT
	 /9ejLzidJ/AS/n8myzVCDgNUC84x8Y6AtOwFZwpgrNuubKW9SckdG9p06Q0kmY8eSvzK9
	 4YwWpGamEveKuhl4k5BmVkSdxIET0STNvZ4rQ9aMu7i+Dwqb46N+wGL9IMYFdUn1pVgzn
	 +8ilG/+kkWbeTEiGgyc7TlutFTian6gDm9VBF25qqDc9FLOjs3Ed4n5fK7oDn2/8BcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YsVSQfbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.80
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013080.outbound.protection.outlook.com [52.103.7.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05139606A31D;
	Wed,  9 Dec 2026 14:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05139606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YsVSQfbd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NfJbd47w0Fan/s/q03dPONuv7EPAocOccJytoOpJX92/N8Hy5tTpz4cJbS5V/mnAhzYENbp9cqt0k1GqCG1CVPFgBlqYKIGDXoE/CfhhM3LFpxzno+WwlH6ro47YQ9fRduxXkmPW+1gmnxKBN983iisnPoW4v9rX69y7J893lXsMuKhs2SB94JGUI6sBb8EY/AwCQadohvXxSlcuN5yhKOgSiG9F5eZ+1MFVRWVmkI2JrZQOzy7UJn1JgMfJsYYXcmbl1mLZ2cp7yMGBRGNL9WMApVXE/7L4Gpoj2rLKKV10T1mR5uAVWpBERP54r9c9q8oj1GNLgu1pZKCJ7RRd3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cDaZUedDN6nNiO9ggdavFGBwhzzTSN8l4tsf9662YM4=;
 b=sEfFCihcESOvMiqhIBXoL3Yk8saNSrnDPFpKILASAA+cRL3a2uxlI0xA0N7huFmm+pDyJ/KzpVbTqwm+seIDRQ9JomBboI3SjifYbxpP93R5qpTAf99kUKMZhOruLaIS0rvBdJUODHnGINyk1XzLSspRBDmZnZiaSbnhbe4XDb6D7K71OtnqAJA7p5CSRc+4Kq+CuO1vGg+d4ZzLjDSHhu1X2RySLF7zBMrR8gRTAWHqEVkcZjJGEP+5309ah25Bb0oCDDRBcty197o+dWCYVjFzI8jCi+j4tyBK6NHIIIeHJN1Z4N4OmTRvg272HcwEIrSJLNS+4R6mDMnCMvxxfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cDaZUedDN6nNiO9ggdavFGBwhzzTSN8l4tsf9662YM4=;
 b=YsVSQfbdGBJp0KjYHlNtewurgeTF1xl/qpA43ZSi1r22aGN3ylsjzcFmDl8xziSxe8LQhdMEl31sDPVfXssdzp+SAX9cIGSYAZNG8y+Odxy2I1Eo+ZTny+Tmi85JKxm3eVccHWO/byDneEgY/r0fSS70Fk76KFm+YWgF8SDUzq32/KxksyTOLmBhUxm9JHpIDYtGrYadiAOsW6m8ACZNbrbzbCxVMSzoAUMYrvaz8YcG519aTW3NxJjlr3z9nq3bUQ0E++jbXd6F7UoWL85jAqQKvUU5ofulhqk1jsyHIUzoiRfqov9l3IGD8KMNqlgKQ+jebPoyZCKchWpvt+E2ig==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by CH3PR12MB8709.namprd12.prod.outlook.com (2603:10b6:610:17c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 14:51:03 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:51:03 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] hwmon: Add Razer PWM PC Fan Controller driver
Date: Wed,  9 Dec 2026 08:50:52 -0600
Message-ID:
 <SN1PR12MB2528AFCFA9CF8CFDF73DECE2A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0104.namprd03.prod.outlook.com
 (2603:10b6:610:cd::19) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261209145054.243721-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|CH3PR12MB8709:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d763e97-abb5-48c4-be68-08df5603d8b0
X-MS-Exchange-SLBlob-MailProps:
	obhAqMD0nT+6TxoHw5fNkboUl/ASnSn2k1DMlx/p3SimL90QJGwlSczNYB0zTvglqUfBeJiCdFdmjjWZGuEegohro8OAlP16lDl0Z74hZDNCBeixEuQGcBPN2G9IJpRCX9RQ6c+gLDrtetjbIPaf4ldo2fwyWdv9Z6p3R95OuelSX+KwlQvfyjj/mUHlr98Rmt/6px/2ly/1XIYZ1oYuUiNqUaGkLKjfuZDqeSs8m9BRtXjYACSKcvCZrrsRKjxNH1G4LTKr0cGe5UIkfiWi9ONetjxWhU5I683ZQOJUZM3ExV68X9n1B/Y9QnyM2oF2WEZN9v5NBbFSlIu/bkMSZZY5fhiqlhbkj2lz3gge1DLs1aIwgf8qVjXZQ98xVwl7JzGAmvitAA8X/n4tg2Z3cYjO47y0Px718yANdMH4AHjvsHn/6BKFyoaJzPELKewCf0we5PvIISgKwkoNMEpeeWDjkz7ot2hKqqq5P+ajkvMsThOxX6nUl3ywtwEPi9IZGG7ZkMQ75wSfLwV65SWFqvBND2Sxkz4X8CMHF72ywmQ5kgruzeJw/I2aYaRKOv/qQDmnBvpG9Sz/gE3QyNYVHJqubQQq+HV828wAy0VBxV1w96uLlYZQRAuNeA0mgyIiO10AkwqFwx3Ca7zB+KuSlwUp0+EZy54Q1BJdMtC4LcGl02UiaJTKMAScN8a6d4NkLp0vyJisu3JLHd6/Xp3TQL+Pf3r3v7QOMREhEm2hrwl+8bs9S8WWM84g1V7j/iCRJTfZIp/LLROMwsgZr47T+wQnorP6Zc/4olbjZcamJDXwy3UqNT+81S1C58XBVl9+
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|24021099003|24121999003|12121999013|22091999003|15080799012|19110799012|8060799015|260925184616899003|4140399003|25010399006|5072599009|41001999006|5062599005|51005399006|10035399007|1602099012|40105399003|26121999007|440099028|4302099013|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?vdyQdt5BO131kL//Dg4hizgRKQbHVonkoIMhMii84IpU5vy6tw5RYnHsnkuX?=
 =?us-ascii?Q?EAi/vWg4yQA2l5gS67cs05/IFyjl/k8qD68WBjMP1i1n9PUBQVdj1dq7shKF?=
 =?us-ascii?Q?bvHK70jupZrn31YSuu6ydHeTPdZ4qIqD8MsLF4/AX0H7nGU8bSZRBNjoQG+r?=
 =?us-ascii?Q?sEbfu3/Qq113qqdV1Uq/14jqJeXT+LUZAFjNkCnHSBnbdhwqkBom7mfvy8z4?=
 =?us-ascii?Q?ZW62OB2g+kTIVv5sFOj/jlO/odhDayWOqBsZKwndxZFsrYVzmBn9ihcQ4PGH?=
 =?us-ascii?Q?p7Z3pD1I3N91QmQMJbTzVAIq5kDXxSkNLwXkaiFoTDatKNpP8C1tnJRAOhEU?=
 =?us-ascii?Q?MXB/2/T/9LoxZucEoPr3i1IuWZ7gs5UWtKWqJ0JvJfcWGt+WbBqnfy9GraiM?=
 =?us-ascii?Q?Ek44TQraZaq8sxM01YDT4sfhy20hMaO4q9bNSpXc32Bg2AjAShd7v/66k5F5?=
 =?us-ascii?Q?3L5TiDb4wg9qHP9CKcvRPAHDSIUXjiTaf6lFARPRWk/Ob6ABVDrPeazJz0WL?=
 =?us-ascii?Q?PFHjHjF96Wx2HkRM2J2XLAzqRiBsKsUhBxb3qDWfDTXjA/q0c75r84Udadvj?=
 =?us-ascii?Q?4jyxKnCDYyUMoI/KTMFgbgeHzHfS8aM3re1t8oxMSBcxJznq3nWu3lU5EnF+?=
 =?us-ascii?Q?e/8YCp4hGrVQABodj33fm8cX2BhdXGlvhvkAIOkMo47myS8naNv/2h99UluV?=
 =?us-ascii?Q?Q3exl5eMMR73Neh8jD5FRDaWLcorBAvK3t/OEzfase7X6kVnf6TNOfN20UGd?=
 =?us-ascii?Q?44eVIyzsnTrRTqRjwWkGiTHU4B/sNHGoJMroNaYwr0y48ijW3hawbEI62n5O?=
 =?us-ascii?Q?+YEZvqTIMdmHZw2tcy4g/e1ZH5M621tW6OsOwbpnMYUmUzyaePjeDqboKo+l?=
 =?us-ascii?Q?mLq/R0HvszOVs6K/Sv5s3ZyX0UydExdmck4LsSA6xwQOjoBUs6UhQvgxwBj0?=
 =?us-ascii?Q?vbE4uJUqRm4p0CYPpYe9KY+yh0Y2XFs+qKFnaAgYzr968A2da3jZiBBkQ9/B?=
 =?us-ascii?Q?ytockvXZGVDlllpj/ma7Jay5JGIvKku+rCv2DoHVd4fjDXETlV/mPGpm4XnA?=
 =?us-ascii?Q?LttLroFUOeUBUFOSJTVoVjTF57jRv0yl/Tv0+MSAyXPiFpdHCCnSEiVcLJKp?=
 =?us-ascii?Q?MtbEk5U8TXXJ+zrHh4nFBhVimgua3EvkzlKF7IduWOwdy2oqcy0UdYi0uMcf?=
 =?us-ascii?Q?yeGCNI15WilMqovA?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z1k2FeL1bXjgkfZ7uo1bUJZVnJU913p8na/4rx/H2jPDIbzp/qER31Mai16i?=
 =?us-ascii?Q?y+T68gQsEZ3yTcNasHUS4UR/K9wlqZmZEpAAvGqAM344i34EQoXDiOpQCdeE?=
 =?us-ascii?Q?x/pFNwTnlCJNOtybwWcLOKq6Z+GB8TxCLDJ4B6Lroa1IAwAopUzHnu6brNOj?=
 =?us-ascii?Q?/GF43h9Ri66uTSH8ZAICupy+NBDUk4hjh0HPxqe8EywWX+c55f+J//XiVmNF?=
 =?us-ascii?Q?h7uCUyPKko2pUA6cmX8PQlaUG0m/78wVz+5f4OBG3EQeZtV8J/Yw6rc1rUAX?=
 =?us-ascii?Q?2h7/6cft8ZjJnLTg1kP7QatNZ9qZwtZ8/6JH5Ji7ONjx6GFrb+lnJs6y0Ah6?=
 =?us-ascii?Q?+9kPSq2y5ObkKJzL58gr5HSJf34trdvmlUVViKs/ZYddtwlIJNhdNMqDggBE?=
 =?us-ascii?Q?yW7jamc+GQNmwIeR7dKVhW9YZL8M5eTaXHeBjrTQvCtgwbTcZi6qxxdauMoG?=
 =?us-ascii?Q?mZB+MWYfHOjwTukdcDrWVqjgsOV3fPxlz8Zu5yNJ6oIMZ4ZdLsRGOD9cdGBH?=
 =?us-ascii?Q?NPE+a5ZVcNosHfFTMTsghdKlhCB7t6Hmm5S7oCtl6pBbbo+XsWi7Z5iEBaLL?=
 =?us-ascii?Q?BvO6EqvOkDWqJU7ANGLXEhO0HUDcDnrvu5NehnXbMQzvUxRz8su9QAzjykqX?=
 =?us-ascii?Q?YT7wSLsSF6eYUW1GL1+S3q6xkWKl8LtYKW0Ye0eCwkNca0ZMK33zIWkCgP/m?=
 =?us-ascii?Q?ImM5Tbtdz49Xuo8VvY6mCJxoqvAVP43bZ7LYOtpvYIGtbn6GMFVX7bVXeLQZ?=
 =?us-ascii?Q?QEecVSl7R7pQoudArhHcpQOjm5wjzHQ7WAwEUMGjzNn7fMdu2qEX2fxPgdcx?=
 =?us-ascii?Q?QbLd4wY29/Tm9qD+tkvQUVxep7S9Wc9Kw0NE5CTiF6iax5uSAF683msicanH?=
 =?us-ascii?Q?Geb92q8lGYmzRO8MtLxftAOgXO3r2t1jW6mSbKgVhn1Oc4NwVuCTcXJYHmx5?=
 =?us-ascii?Q?hSjzaurqDF0KhJHBgneuuTu2vUTR5HuF2WLsVwKNU1EqxGZ252gy+zIrw4WV?=
 =?us-ascii?Q?TF+B4UcDX2WcOOib8/pCbYy8adepO1gxs8FpWIX65hzfrx9pybxBbLcwDpuy?=
 =?us-ascii?Q?8+NkKlhaNEEzMxVwA3VpdTdiv4KoIJNpKcz6yAiEiKBIQCVKSSceby8ltcQc?=
 =?us-ascii?Q?SAJAzr9mloVm6tIcVD9aPbSKR4RqCHJDzm6G6YzJHoUsfkX5+r3tJXyxPND+?=
 =?us-ascii?Q?T07pRYwut29hGESv+Hx9XmBIamGt9f0A6kY+9YQTLgcXVpf+AK3e3TzcE6F7?=
 =?us-ascii?Q?4c8P9xTTdiCXkAnJxmJmsE0nDHtzLiMzuyZ8kEkcDhSrxCrVpAl0I8AMMjrN?=
 =?us-ascii?Q?GWnF9yuyeqmjWn1iZaaQxb6VMYJnhAxKCV8zj+Qih4Gt/KGnr5r2eL5j5zuj?=
 =?us-ascii?Q?wgtcJDIwXQhpxIsV2kfqAGHNRuce8E3sRsBz9aFBtB3I+brs4w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d763e97-abb5-48c4-be68-08df5603d8b0
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:51:03.4744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8709

This is a USB HID fan controller (VID 0x1532, PID 0x0F3C) that supports
up to 8 connected fans. The driver exposes their RPM readings and allows
setting their PWM duty cycles.

The controller can report which of its ports actually have fans connected,
and whether those fans are 3-wire or 4-wire. The driver uses this
information to limit the exposed sysfs attributes to meaningful ones.

Although the controller supports hotplugging fans (it can generate an event
when this happens), I've chosen to not implement this in the driver,
because it seems like a big headache (manually tracking and dynamically
adding/removing all those sysfs files) for little gain (is anyone actually
hotplugging their fans?). Instead the driver just queries which fans are
present once at startup and goes with that.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---

Tested by manually poking sysfs attributes, and in CoolerControl.

---
Changes in v3:

- Removed hid_open, it's unnecessary if we don't care about hotplug events
- Disabled runtime PM by adding hid_hw_power(hdev, PM_HINT_FULLON) to probe()
- Wrapped PM callbacks in pm_ptr()

Link to v2: https://lore.kernel.org/SN1PR12MB25289CFE2379FCE6727E8DCAA5482@SN1PR12MB2528.namprd12.prod.outlook.com

---
Changes in v2:

- Made the driver a HID USB instead of USB driver
- Moved nonstandard sysfs attributes into debugfs
- Made packet sequence numbers go from 0 to 31 instead of 0 to 30
- Fixed checkpatch warnings (added empty line, msleep(10) -> fsleep(10 * USEC_PER_MSEC))
- Ensured padding bytes in razer_pwm_report are zero-initialized
- Added reset_resume
- Set cached_pwm_might_be_stale to true when PWM initialization in probe() fails

Link to v1: https://lore.kernel.org/SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com

---
 Documentation/hwmon/index.rst                 |   1 +
 .../hwmon/razer_pwm_pc_fan_controller.rst     |  45 ++
 MAINTAINERS                                   |   7 +
 drivers/hwmon/Kconfig                         |  10 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/razer_pwm_pc_fan_controller.c   | 555 ++++++++++++++++++
 6 files changed, 619 insertions(+)
 create mode 100644 Documentation/hwmon/razer_pwm_pc_fan_controller.rst
 create mode 100644 drivers/hwmon/razer_pwm_pc_fan_controller.c

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 9955a525436a..ebe686e9547f 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -235,6 +235,7 @@ Hardware Monitoring Kernel Drivers
    q54sj108a2
    qnap-mcu-hwmon
    raspberrypi-hwmon
+   razer_pwm_pc_fan_controller
    sbrmi
    sbtsi_temp
    sch5627
diff --git a/Documentation/hwmon/razer_pwm_pc_fan_controller.rst b/Documentation/hwmon/razer_pwm_pc_fan_controller.rst
new file mode 100644
index 000000000000..6a6fb7886687
--- /dev/null
+++ b/Documentation/hwmon/razer_pwm_pc_fan_controller.rst
@@ -0,0 +1,45 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Kernel driver razer_pwm_pc_fan_controller
+=========================================
+
+Supported devices:
+
+* Razer PWM PC Fan Controller (USB HID, VID 0x1532, PID 0x0F3C)
+
+Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
+
+Description
+-----------
+
+This driver provides hwmon support for the Razer PWM PC Fan Controller, a USB
+fan controller that supports up to 8 3-wire or 4-wire fans.
+
+At startup, the driver queries which of the controller's ports have fans
+connected, and doesn't query this again. This means that if a fan is hotplugged,
+the change will not be detected until the controller itself is disconnected
+and reconnected, or the system is rebooted.
+
+Sysfs entries
+-------------
+
+================= ==== ========================================================
+fan[1-8]_input    RO   Fan speed in RPM. Only exposed for those ports that
+                       have a fan connected (whether 3-wire or 4-wire).
+pwm[1-8]          RW   PWM duty cycle (0-255). Reads return the last
+                       successfully written value. Initialized to 127.
+                       Only exposed for those ports that have a 4-wire fan
+                       connected. Because the controller's firmware doesn't
+                       allow setting a duty cycle less than 33%, any values
+                       below 85 are rounded up to 85 (expect for 0, which
+                       disables the fan).
+================= ==== ========================================================
+
+Debugfs entries
+---------------
+
+================= ===== =======================================================
+firmware_version  RO    The controller's firmware version in the format
+                        "%u.%u.%u.%u".
+serial_number     RO    The controller's serial number as an ASCII string.
+================= ===== =======================================================
diff --git a/MAINTAINERS b/MAINTAINERS
index 4d926c47ad8d..4483023994e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22834,6 +22834,13 @@ F:	drivers/clk/clk-rp1.c
 F:	drivers/misc/rp1/
 F:	drivers/pinctrl/pinctrl-rp1.c
 
+RAZER PWM PC FAN CONTROLLER DRIVER
+M:	Victor Chernyakin <chernyakin.victor.j@outlook.com>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/hwmon/razer_pwm_pc_fan_controller.rst
+F:	drivers/hwmon/razer_pwm_pc_fan_controller.c
+
 RC-CORE / LIRC FRAMEWORK
 M:	Sean Young <sean@mess.org>
 L:	linux-media@vger.kernel.org
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index fecff8610ea8..c37b39815d03 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1981,6 +1981,16 @@ config SENSORS_RASPBERRYPI_HWMON
 	  This driver can also be built as a module. If so, the module
 	  will be called raspberrypi-hwmon.
 
+config SENSORS_RAZER_PWM_PC_FAN_CONTROLLER
+	tristate "Razer PWM PC Fan Controller"
+	depends on USB_HID
+	help
+	  This driver provides support for the 8-channel Razer PWM PC Fan
+	  Controller.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called razer_pwm_pc_fan_controller.
+
 config SENSORS_SL28CPLD
 	tristate "Kontron sl28cpld hardware monitoring driver"
 	depends on MFD_SL28CPLD || COMPILE_TEST
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index 1229b6b3996d..abf23654a3a5 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -207,6 +207,7 @@ obj-$(CONFIG_SENSORS_PT5161L)	+= pt5161l.o
 obj-$(CONFIG_SENSORS_PWM_FAN)	+= pwm-fan.o
 obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+= qnap-mcu-hwmon.o
 obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+= raspberrypi-hwmon.o
+obj-$(CONFIG_SENSORS_RAZER_PWM_PC_FAN_CONTROLLER) += razer_pwm_pc_fan_controller.o
 obj-$(CONFIG_SENSORS_SBTSI)	+= sbtsi_temp.o
 obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+= sch56xx-common.o
 obj-$(CONFIG_SENSORS_SCH5627)	+= sch5627.o
diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
new file mode 100644
index 000000000000..eb070ece2434
--- /dev/null
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -0,0 +1,555 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Razer PWM PC Fan Controller driver
+ *
+ * Based on a userspace C# driver by Evan Mulawski, a kernel driver
+ * derived from it by SlimRG, and partly on code from the OpenRazer project.
+ *
+ * Copyright (C) 2026 Victor Chernyakin <chernyakin.victor.j@outlook.com>
+ *
+ * As with all Razer device drivers, this driver was developed by reverse
+ * engineering Razer's config program Synapse. The controller's protocol
+ * is still not 100% understood, hence some fields here have funny
+ * names like "always_1".
+ *
+ * This driver was developed against firmware version 1.1.0.0. If you're seeing
+ * issues, one thing to check is whether your firmware version differs.
+ */
+
+#include <linux/debugfs.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/hid.h>
+#include <linux/hwmon.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/usb.h>
+
+#define RAZER_PWM_CHANNEL_COUNT		8
+
+#define RAZER_PWM_STATUS_BUSY		0x01
+#define RAZER_PWM_STATUS_SUCCESS	0x02
+#define RAZER_PWM_STATUS_ERROR		0x03
+#define RAZER_PWM_STATUS_TIMEDOUT	0x04
+#define RAZER_PWM_STATUS_INVALID	0x05
+
+#define RAZER_PWM_CMD(_command, _payload_len)	\
+	.command = cpu_to_be16(_command),	\
+	.payload_len = (_payload_len)
+
+#define RAZER_PWM_CMD_GET_SERIAL_NUMBER		RAZER_PWM_CMD(0x0082, 16)
+#define RAZER_PWM_CMD_GET_FIRMWARE_VERSION	RAZER_PWM_CMD(0x0087,  4)
+#define RAZER_PWM_CMD_GET_FAN_INFO		RAZER_PWM_CMD(0x00B5, 80)
+#define RAZER_PWM_CMD_SET_CHANNEL_MODE		RAZER_PWM_CMD(0x0D02,  4)
+#define RAZER_PWM_CMD_SET_DUTY_CYCLE		RAZER_PWM_CMD(0x0D0D,  3)
+#define RAZER_PWM_CMD_GET_RPM			RAZER_PWM_CMD(0x0D81,  6)
+
+#define RAZER_PWM_CHANNEL_MODE_MANUAL		0x04
+#define RAZER_PWM_CHANNEL_MODE_QUIET		0x05
+#define RAZER_PWM_CHANNEL_MODE_NORMAL		0x06
+#define RAZER_PWM_CHANNEL_MODE_PERFORMANCE	0x07
+
+#define RAZER_PWM_FAN_TYPE_NOT_PRESENT	0
+#define RAZER_PWM_FAN_TYPE_4WIRE	1
+#define RAZER_PWM_FAN_TYPE_3WIRE	2
+
+struct razer_pwm_firmware_version {
+	u8 major;
+	u8 minor;
+	u8 patch;
+	u8 hotfix;
+};
+
+struct __packed razer_pwm_report {
+	u8 report_id;
+	u8 status;
+	u8 sequence_number;
+	__be16 remaining_count;
+	u8 protocol_type;
+	u8 payload_len;
+	__be16 command;
+	union {
+		u8 payload[80];
+
+		char serial_number[16]; /* ASCII string, null terminated. */
+
+		struct razer_pwm_firmware_version firmware_version;
+
+		struct __packed {
+			u8 always_5; /* Is this why the channels below are + 5? */
+			u8 always_8; /* The number of channels? */
+			u8 fan_type[RAZER_PWM_CHANNEL_COUNT];
+			u8 unused[70];
+		} fan_info;
+
+		struct __packed {
+			u8 always_1;
+			u8 channel_plus_5;
+			u8 percent;
+			u8 unused[77];
+		} set_duty_cycle;
+
+		struct __packed {
+			u8 always_1;
+			u8 channel_plus_5;
+			u8 mode;
+			u8 unused[77];
+		} set_channel_mode;
+
+		struct __packed {
+			u8 always_1;
+			u8 channel_plus_5;
+			__be32 rpm;
+			u8 unused[74];
+		} get_rpm;
+	};
+	u8 checksum;
+	u8 reserved;
+};
+
+static_assert(sizeof(struct razer_pwm_report) == 91);
+
+struct razer_pwm_dev {
+	__dma_from_device_group_begin();
+	struct razer_pwm_report report;
+	__dma_from_device_group_end();
+	struct hid_device *hdev;
+	struct device *hwmon_dev;
+	struct dentry *debugfs;
+	char serial_number[16];
+	struct razer_pwm_firmware_version firmware_version;
+	u8 cached_pwm[RAZER_PWM_CHANNEL_COUNT]; /* [0, 255] */
+	bool cached_pwm_might_be_stale[RAZER_PWM_CHANNEL_COUNT];
+	u8 fan_type[RAZER_PWM_CHANNEL_COUNT];
+	u8 current_sequence_number;
+};
+
+static u8 razer_pwm_compute_checksum(const struct razer_pwm_report *report)
+{
+	u8 checksum = 0;
+
+	/* Not all the report's bytes participate in the checksum. */
+	for (int i = 3; i < 89; i++)
+		checksum ^= ((const u8 *)report)[i];
+
+	return checksum;
+}
+
+static int razer_pwm_send_report(struct razer_pwm_dev *d)
+{
+	unsigned long timeout;
+	int ret;
+
+	++d->current_sequence_number;
+	d->current_sequence_number %= 32;
+
+	d->report.sequence_number = d->current_sequence_number;
+	d->report.checksum = razer_pwm_compute_checksum(&d->report);
+
+	ret = hid_hw_raw_request(d->hdev, 0, (u8 *)&d->report, sizeof(d->report),
+				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(d->report))
+		return -EIO;
+
+	timeout = jiffies + msecs_to_jiffies(500);
+	for (;;) {
+		/* Synapse seems to use approximately this delay. */
+		fsleep(10 * USEC_PER_MSEC);
+
+		ret = hid_hw_raw_request(d->hdev, 0,
+					 (u8 *)&d->report, sizeof(d->report),
+					 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
+		if (ret < 0)
+			return ret;
+		if (ret != sizeof(d->report))
+			return -EIO;
+
+		if (d->report.checksum != razer_pwm_compute_checksum(&d->report))
+			return -EIO;
+
+		if (d->report.sequence_number != d->current_sequence_number ||
+		    d->report.status == RAZER_PWM_STATUS_BUSY) {
+			if (time_after(jiffies, timeout))
+				return -ETIMEDOUT;
+
+			continue;
+		}
+
+		switch (d->report.status) {
+		case RAZER_PWM_STATUS_SUCCESS:
+			return 0;
+		case RAZER_PWM_STATUS_TIMEDOUT:
+			return -ETIMEDOUT;
+		case RAZER_PWM_STATUS_INVALID:
+			return -EINVAL;
+		default:
+			return -EIO;
+		}
+	}
+}
+
+static int razer_pwm_set_pwm(struct razer_pwm_dev *d, u8 channel, u8 val)
+{
+	int ret;
+
+	d->cached_pwm_might_be_stale[channel] = true;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_SET_CHANNEL_MODE,
+		.set_channel_mode = {
+			.always_1 = 1,
+			.channel_plus_5 = channel + 5,
+			.mode = RAZER_PWM_CHANNEL_MODE_MANUAL,
+		},
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return ret;
+
+	/*
+	 * The controller's firmware refuses to set any duty cycle lower
+	 * than 33% (it rounds up any lower values to 33%, expect of course for
+	 * the value 0, which disables the fan). Reflect that behaviour here.
+	 */
+	if (val != 0)
+		val = umax(val, 255 / 3);
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_SET_DUTY_CYCLE,
+		.set_duty_cycle = {
+			.always_1 = 1,
+			.channel_plus_5 = channel + 5,
+			.percent = DIV_ROUND_CLOSEST(val * 100, 255),
+		},
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return ret;
+
+	d->cached_pwm_might_be_stale[channel] = false;
+	d->cached_pwm[channel] = val;
+	return 0;
+}
+
+static int razer_pwm_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+				u32 attr, int channel, long *val)
+{
+	struct razer_pwm_dev *d = dev_get_drvdata(dev);
+	int ret;
+
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+			d->report = (struct razer_pwm_report) {
+				RAZER_PWM_CMD_GET_RPM,
+				.get_rpm = {
+					.always_1 = 1,
+					.channel_plus_5 = channel + 5,
+				},
+			};
+			ret = razer_pwm_send_report(d);
+			if (ret)
+				return ret;
+
+			*val = be32_to_cpu(d->report.get_rpm.rpm);
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			if (d->cached_pwm_might_be_stale[channel])
+				return -ENODATA;
+
+			*val = d->cached_pwm[channel];
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int razer_pwm_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+				 u32 attr, int channel, long val)
+{
+	struct razer_pwm_dev *d = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			if (val < 0 || val > 255)
+				return -EINVAL;
+
+			return razer_pwm_set_pwm(d, channel, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t razer_pwm_hwmon_is_visible(const void *drvdata,
+					  enum hwmon_sensor_types type,
+					  u32 attr, int channel)
+{
+	const struct razer_pwm_dev *d = drvdata;
+
+	switch (type) {
+	case hwmon_fan:
+		switch (attr) {
+		case hwmon_fan_input:
+			switch (d->fan_type[channel]) {
+			case RAZER_PWM_FAN_TYPE_3WIRE:
+			case RAZER_PWM_FAN_TYPE_4WIRE:
+				return 0444;
+			default:
+				return 0;
+			}
+		default:
+			return 0;
+		}
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			switch (d->fan_type[channel]) {
+			case RAZER_PWM_FAN_TYPE_4WIRE:
+				return 0644;
+			default:
+				return 0;
+			}
+		default:
+			return 0;
+		}
+	default:
+		return 0;
+	}
+}
+
+#ifdef CONFIG_DEBUG_FS
+
+static int firmware_version_show(struct seq_file *seqf, void *unused)
+{
+	struct razer_pwm_dev *d = seqf->private;
+
+	seq_printf(seqf, "%u.%u.%u.%u\n",
+		   d->firmware_version.major, d->firmware_version.minor,
+		   d->firmware_version.patch, d->firmware_version.hotfix);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(firmware_version);
+
+static int serial_number_show(struct seq_file *seqf, void *unused)
+{
+	struct razer_pwm_dev *d = seqf->private;
+
+	seq_printf(seqf, "%.*s\n", (int)sizeof(d->serial_number), d->serial_number);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(serial_number);
+
+static void razer_pwm_debugfs_init(struct razer_pwm_dev *d)
+{
+	char dir_name[64];
+	int ret;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_FIRMWARE_VERSION,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return;
+
+	d->firmware_version = d->report.firmware_version;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_SERIAL_NUMBER,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		return;
+
+	memcpy(d->serial_number, d->report.serial_number, sizeof(d->serial_number));
+
+	scnprintf(dir_name, sizeof(dir_name), "razer_pwm_pc_fan_controller-%s",
+		  dev_name(&d->hdev->dev));
+	d->debugfs = debugfs_create_dir(dir_name, NULL);
+
+	debugfs_create_file("serial_number", 0444, d->debugfs, d, &serial_number_fops);
+	debugfs_create_file("firmware_version", 0444, d->debugfs, d, &firmware_version_fops);
+}
+
+#else
+
+static void razer_pwm_debugfs_init(struct razer_pwm_dev *d) {}
+
+#endif /* CONFIG_DEBUG_FS */
+
+static const struct hwmon_ops razer_pwm_hwmon_ops = {
+	.is_visible = razer_pwm_hwmon_is_visible,
+	.read = razer_pwm_hwmon_read,
+	.write = razer_pwm_hwmon_write,
+};
+
+static const struct hwmon_channel_info *const razer_pwm_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_INPUT, HWMON_F_INPUT,
+			   HWMON_F_INPUT, HWMON_F_INPUT,
+			   HWMON_F_INPUT, HWMON_F_INPUT,
+			   HWMON_F_INPUT, HWMON_F_INPUT),
+	HWMON_CHANNEL_INFO(pwm,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT,
+			   HWMON_PWM_INPUT, HWMON_PWM_INPUT),
+	NULL
+};
+
+static const struct hwmon_chip_info razer_pwm_chip_info = {
+	.ops = &razer_pwm_hwmon_ops,
+	.info = razer_pwm_hwmon_info,
+};
+
+static int razer_pwm_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	return 0;
+}
+
+static int razer_pwm_resume(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
+		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
+			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
+	}
+
+	return 0;
+}
+
+static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
+{
+	struct usb_interface *intf;
+	struct razer_pwm_dev *d;
+	int ret;
+
+	if (!hid_is_usb(hdev))
+		return -ENODEV;
+
+	intf = to_usb_interface(hdev->dev.parent);
+	if (intf->cur_altsetting->desc.bInterfaceNumber != 0)
+		return -ENODEV;
+
+	d = devm_kzalloc(&hdev->dev, sizeof(*d), GFP_KERNEL);
+	if (!d)
+		return -ENOMEM;
+
+	d->hdev = hdev;
+	hid_set_drvdata(hdev, d);
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DRIVER);
+	if (ret)
+		return ret;
+
+	/*
+	 * We keep the controller powered for as long as the driver is bound,
+	 * because fans are important for system health and should not be
+	 * suspended as long as the system is running.
+	 */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret)
+		goto err_hid_hw_stop;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_FAN_INFO,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		goto err_hid_hw_power;
+
+	memcpy(d->fan_type, d->report.fan_info.fan_type, sizeof(d->fan_type));
+
+	/* Set fans to 50% by default. */
+	memset(d->cached_pwm, 127, sizeof(d->cached_pwm));
+	razer_pwm_resume(hdev);
+
+	razer_pwm_debugfs_init(d);
+
+	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
+						       "razer_pwm_pc_fan_controller",
+						       d,
+						       &razer_pwm_chip_info,
+						       NULL);
+	if (IS_ERR(d->hwmon_dev)) {
+		ret = PTR_ERR(d->hwmon_dev);
+		goto err_remove_debugfs;
+	}
+
+	return 0;
+
+err_remove_debugfs:
+	debugfs_remove_recursive(d->debugfs);
+err_hid_hw_power:
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+err_hid_hw_stop:
+	hid_hw_stop(hdev);
+	return ret;
+}
+
+static void razer_pwm_remove(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	hwmon_device_unregister(d->hwmon_dev);
+	debugfs_remove_recursive(d->debugfs);
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+	hid_hw_stop(hdev);
+}
+
+static const struct hid_device_id razer_pwm_table[] = {
+	{ HID_USB_DEVICE(0x1532, 0x0F3C) },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, razer_pwm_table);
+
+static struct hid_driver razer_pwm_driver = {
+	.name = "razer_pwm_pc_fan_controller",
+	.id_table = razer_pwm_table,
+	.probe = razer_pwm_probe,
+	.remove = razer_pwm_remove,
+	.suspend = pm_ptr(razer_pwm_suspend),
+	.resume = pm_ptr(razer_pwm_resume),
+	.reset_resume = pm_ptr(razer_pwm_resume),
+};
+
+static int __init razer_pwm_init(void)
+{
+	return hid_register_driver(&razer_pwm_driver);
+}
+
+static void __exit razer_pwm_exit(void)
+{
+	hid_unregister_driver(&razer_pwm_driver);
+}
+
+/* When compiled into the kernel, initialize after the HID bus. */
+late_initcall(razer_pwm_init);
+module_exit(razer_pwm_exit);
+
+MODULE_AUTHOR("Victor Chernyakin <chernyakin.victor.j@outlook.com>");
+MODULE_DESCRIPTION("Razer PWM PC Fan Controller driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

