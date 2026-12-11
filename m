Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027234;
	b=vY0UgMhjjDZKLuSHMaLbaqBFGVMplKXPabYA92XzEkHFrXSnzajHOe8xkuCl/B3DGv2r
	 2bGooXTVlna6kpEBYiyScTl3UQ5iA+8Rd90VhC4SqRkL83k3ie6afbC+wS7O7Aa5/jKF7
	 azRZIOinQ1k+Eg+4+KzpNSSzW0IWnT2keohLnwQPQYjN6K7Am3uEPMoH2+KZRpBKCUXG/
	 nsomJ7PVaULZbr1iJ0iscDM2KU6R2j3JZo21dn0NghQuU+++m77BYQj4brXPKehBPBkFA
	 UEs1TRFWQ3na1f9GoswNKn14O0uphQYIhhO1ThWfnJ+gRmUdqHlATa4LClbRT+Qd1Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027234;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=nNZu9HQQn+kH/8Br345OYSPtsZZjUY2lyU2ei2zikHI=;
	b=tGI237UM5IjXP42oozyjahl3yyPD8fcNEwoxxFAebAhAXwNCfmbAWpaMhtXss+2k8d/e
	 rooOYUa3rCU4oFdh4vgRIuupk/Vo+tvQRN86LBwk3CTv+OFhUS016kuu8TOMR/HQtWTSD
	 aARoKD/FmFr1VIC45xgbXUUDT7zbTwE5Wj3tTNTzFLI1l/qHajNrcKK9USMXkaL5xuty/
	 jgMVOUTEpthnbEeQX5HfK1jZiRvI7sbwsn82HQ9zCjErTx5BM/M9Iw20MG21QrXTnSEVE
	 l2qUes6ytBiQtygU30OqPVRB/oU8smgNWZn8PX9IsSM/yVyX3OdOeZslyhq2SUH+sLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=URFq3Nt+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012052.outbound.protection.outlook.com [52.103.2.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE1F606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 22:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=URFq3Nt+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bXgpuYkdpnQINu00+X25iyenqR+AXa4aCVZd06hpqIKL4aCzBlvGw8l64wtwJ93UULorMfUdKX4/mYglL+MhuDct+NDvrUWX7hrNUmMvHEik800tVSXdyyhWDoAiSHDmQKWYJPCpkDXrEeEwY37Wh2cfKyO+UdCPI2WOrDN3yq+lwtBK7/ZWELkolQzxIfMN3BI4P7EC89ekJKuGYPNKYtMNrl3vqhvwSzvoBxS6P4iV/7NIHtiokcOWNVnbZdJUEb1MS2SJioVQj30X3awvvlYzXdWfzR0LzI4A8WWIDXn8KrllTWCWgaC0N/NDD6L6gwtxja0bzaJurmEXYdFLww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nNZu9HQQn+kH/8Br345OYSPtsZZjUY2lyU2ei2zikHI=;
 b=TrVdLrX5kxrWLrndn+dVxWDqC5SMw+kpsFT4gE9V/HfMfs0lstTBrfP5MyXP9NkoNFA3txLsP6JG3j1KjoFgzZa8oNnAk+GO0FSQqPUE7mWvufSGeOVzsGn/Z5wT15/chouC6Qik7VnF48bbjSQesKoADB7vMYV+4kbj6H/2ivuy5V4oDXqNF1IQ+AJVC6q3nJ8kjCWA1uP4KT7SMYWv7VTall95jsH5tbrBIuMbnUopuwVo0063sFZkmdXXXJ6varTQ90egJC1fGYy4rEOkc6CqDseusvJq7KmjGFAFm6bsyryIkm5caX3sWAj5zlQavn9r6vLQfai9WYT/e95a0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nNZu9HQQn+kH/8Br345OYSPtsZZjUY2lyU2ei2zikHI=;
 b=URFq3Nt+jMr3uaUdqJDR5ZS8bHABB5fnZ/Meak/2oQ5JFZheFuc0ojMna7YxMrdPItO5rg/NPtF6w3L72E1cEZvP5rMCB+sOZD5PkIGhMJ6sJomYZ8EI0S/+2tG+r0m9DGC4jhMs842zhoYdra6VX+MIiv1ZqfGG9TrHejL76tdCwXdj7oxnk/JB7x4uo47vwqPUremj5ZaNaX4Vp/KikROhjvPdBLmQnUO3yoat/20r3kU2QaPInNfV3yqMSQ7hxM/VQJ0/PEeQuKboLpwJvzMRa3zYJSBVRUrxfaHtCV6D3nC+ehEVkvPAkfC9CmiQ3nklNT6Af69c1QPt+cn7Gw==
Received: from MW2PR12MB2523.namprd12.prod.outlook.com (2603:10b6:907:11::22)
 by PH8PR12MB6988.namprd12.prod.outlook.com (2603:10b6:510:1bf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:13:52 +0000
Received: from MW2PR12MB2523.namprd12.prod.outlook.com
 ([fe80::336b:c57a:e118:4352]) by MW2PR12MB2523.namprd12.prod.outlook.com
 ([fe80::336b:c57a:e118:4352%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:13:52 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: chernyakin.victor.j@outlook.com
Cc: bentiss@kernel.org,
	jikos@kernel.org,
	linux-hwmon@vger.kernel.org,
	linux@roeck-us.net,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v3] hwmon: Add Razer PWM PC Fan Controller driver
Date: Fri, 11 Dec 2026 16:13:44 -0600
Message-ID:
 <MW2PR12MB252305205E7C4CF851E6FB41A5532@MW2PR12MB2523.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB25287D77912BCCC50BB49423A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25287D77912BCCC50BB49423A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5PR03CA0015.namprd03.prod.outlook.com
 (2603:10b6:610:1f1::13) To MW2PR12MB2523.namprd12.prod.outlook.com
 (2603:10b6:907:11::22)
X-Microsoft-Original-Message-ID:
 <20261211221344.333734-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: MW2PR12MB2523:EE_|PH8PR12MB6988:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ab06422-c3eb-44d8-6efa-08df57d409ae
X-MS-Exchange-SLBlob-MailProps:
	obhAqMD0nT+6TxoHw5fNkboUl/ASnSn2Rece26Lj7Cap2aHtGhnLxFGDuXjpaibwyv9drDo1jFzRIgv70anLYVi+6MIZa2/uwYJU5l81+PfDB2X8CIoYOzqZxlQ7CuIa0rt1fDSdC3mxJMWPz+d2fAxaRNeFpRSQBsmW/u6oTcnjUy2ybvOYZ8GIusvRzU+NJWEoVzUj7flTNacp1KIfTfLelfISJC/O0iD/JAS595xoqHQaduZx5YGk3a+m2MazDvOAHiKSQ4XtWdXnw9ZQxAnOy0fM34XjlKQQyC0wBvQklwBq4OFnntdebEh5POm4MTy1SgNL/8epnsEXkwJPkFpLd5vEYDl9e9o727u8MZxJkbKoBpqvgQ9qfNEXRgAqVEF7+wOQTH/xVa7yQemRWtV2XkHe/bWtXwf62naeVaBJBdx4Q2JzA0z4YB0lrVfEyWWs7AYfV7HJkbSn9hwGF2vJ0NGuLUN57q533fA35/3+ucX6lyGFCCnkOh5Bk+NJFNULSvSCflphdEzMxMpHGCoqB8YiWiWyUe4nvmkkzXVGFHesQ5fi68zWkwhAwJELbR0HI0dEVE3Wu0HK1FvOBtEx6OVdOaTCNuB87fIoRZjf7MPF8lolhiFVFcQf3R8YLmP3nXryqeU2U/mn8kEVO/Np4FJorL0tzVhc7dEI0rxpa815h5gxRFdCtqJGsGQZvBLYmChgEZOY0esEYLB/X8QT0uz+WixDYiHQvf9yh5whIQRQAkknfqcJKWHCWUkKu5Z36zcIefxsSLQBdKvqZic0jsWuXA884kZsrMGOxx71IXCbJVK9OQGdfKFjVUfc
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|51005399006|24121999003|15080799012|23021999003|24021099003|22091999003|260925184616899003|19110799012|8060799015|25010399006|4140399003|13031999006|440099028|3412199025|4302099013|12091999003|26121999007|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?AjGTyZG/UG4zV3eBxANJtyrmKGdUBGiob4ruJh21n04mLxy11v3LcJLFFNj4?=
 =?us-ascii?Q?5VpDaPmvRq/ePpAAr8s5DdCmyawXLe1iXpZ24KwfDtQCpC/ilz203bJBG9NA?=
 =?us-ascii?Q?fF8+uOkzfxE3S7aYh9P4JDkR9K6HHb/t9Zkz3zGrQ9/K1Br8gag/+BQnOiec?=
 =?us-ascii?Q?w1JqHSSlBIfXGRcS8TN323d0dcQ0LyPcJEYEcJJftmsVwI0VZXo2guvvddNK?=
 =?us-ascii?Q?N/Xhy0NJuWQINeTkE2B5Ueja10V3PnATHgKRpVPydC6FSCNyH6JWbdsVmUBd?=
 =?us-ascii?Q?5NqxpGpWtRgQG6SfYAajk+jyo+t8dB0CNRWgxdmTd1JOjUdytF9f3mpq2ttX?=
 =?us-ascii?Q?6h+5XmurFR2/3KJksXWhOEWXOcM8L96yykGqYwcLHluMsIO8HPu/R0tWpD0+?=
 =?us-ascii?Q?3naUmlNTmLX9voHXTtt3W/6X96DYkxl+zl/n+wq1rmpyVB9IhCfcS0gbJR7k?=
 =?us-ascii?Q?igV0FdtWXOCp+J7adD2wSqXMQX0RAGKChHBjzF08QaIXN4LNwQzLTCo2PfOv?=
 =?us-ascii?Q?Wpv8m3Tz5MvoiEougOU4US7pLy5N2PooJU4se7ey0YognybwzzBo5N6pM4v7?=
 =?us-ascii?Q?3GApOFazbuzQ9GVo0d7tyRRAuFUu7QRBGGe6YwQKFZcb34ZcQ9Vbzuaoh50e?=
 =?us-ascii?Q?dvSUsQgRRSlAJz+A5O2vfW9Ms6zJZx2Mm3k+huTm9djHBiXB0gmMoGe1cSgg?=
 =?us-ascii?Q?16jAl8X3/HSoaX5yWeqbiGZPvsJwKeuNN8QJdk8onJS5vdMaTprYL+Tn+bcg?=
 =?us-ascii?Q?gyfj5Xng2ubGaUaKQr1QbIiET5zM7ysrjNzXOV1qZ+a4e0+TGU5Slc7r8IEc?=
 =?us-ascii?Q?7toPzIxx0vYvqBTRu5DB4IU1TcbrXAPfdtXEX7jIB4KZ/hbOLtV0BAGjAECw?=
 =?us-ascii?Q?AdR97MpCvkA/9vkEGlZpo0ShEzLQKmEq63vyqB7koeBEMGJiMrNXnTBcCoGK?=
 =?us-ascii?Q?2SIDjYGEKkRfsvIj/hR7In6uNdEUwbtADx8Bams9pIQ6/ZtwQr1/8lpOOwbE?=
 =?us-ascii?Q?3Lqf7hO8qUkjIad7frIY2IV6pxfU6qo999N4DwMnNj+QbTULmOcYDTaEl6Yo?=
 =?us-ascii?Q?PLFUxbwkk4CvIQlbDDw4ne8aMIfN6jDvQoS6SR0b921DNUBvE4MNRMKX9nMo?=
 =?us-ascii?Q?EIb5WaCqV7bt0nuBQ/N6zNJA3LRKboegcy+ub8H53PwFWMyU7gIWwCE=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gfc0heZzC/vQW4Zi8sGdCA7zA5I8Ovtz8LC5qvnjjMoofEX965hJ9MnHSXXQ?=
 =?us-ascii?Q?q+D5Bq/8Za+BDQbDk6p4tfbdM90Qd9DXS/SsRWseOe6XuJfUfrFr2K9wJseh?=
 =?us-ascii?Q?ZpQBGrLy2Ur+AqyAJof3jjYDA2x8rxASPfwm1LNEBCEFNFEaJvaheqQjYElx?=
 =?us-ascii?Q?gSbvfLi34W+eihri54ZXVgWdoFxFp/XkF/Zmay66ZgPrckkqQAdG4GNQTb3/?=
 =?us-ascii?Q?jAI5G4EI3pkrk+ErUdGny19Q8Ood8BV6gjRGeBw0yHQb0K4qMROuKPW/eiex?=
 =?us-ascii?Q?5n1D50zVfKN0rGyiHNCVzBAYPi7IANyYi7aWumH+Wa6JQKlJ9ca87DdarEPf?=
 =?us-ascii?Q?E5eJOmxD/U0JKK2DjU/D3rXocmz6DYLqJ+SeePsnD8w9DNxHtOEkZhqu0B3T?=
 =?us-ascii?Q?coQMHEl2OLIlagY00jjpiF9FZKijgJj0ZzXdTHK8RylQRUdSf+KeBbde3Eru?=
 =?us-ascii?Q?HZfgz0PdN/P7Wmfv+83YlxwwAwJLnDxtIGYXC+XGJSOijuvXyJCA/NbcDBlM?=
 =?us-ascii?Q?ix+xPxvK5xddKQ05WAqF/riZJ+4ImOZK14rL8E7aQpZIynyrv24Ubj6mktX5?=
 =?us-ascii?Q?zpGGrU/4xflbNWPToqRFqwx9huGoAHV0lG876ruzAuZaJ/IPzalqcnMaEDNV?=
 =?us-ascii?Q?bAnBxmFhvM4dXEwv6aoCGbTC19aAf/ZLx0QziGieQHMdj9HuUiZ7A6QcSRsZ?=
 =?us-ascii?Q?AUdnYcDsVTdrsjaYEimPy5NJpzK95rV65Hn6stJQSCSKXcrBe4jgymBD/gP3?=
 =?us-ascii?Q?miJgxtFlY8X0Jeib+Sdi5XS8s2IV0zXIHG9zAhgXOch5pSfM1Xm8jIHqjFKh?=
 =?us-ascii?Q?rHXoLjSCd+tvEpG1uVbcF+DUz2FyZuMV9puuSrl3I39ERM3VhMwATOhzELSO?=
 =?us-ascii?Q?dCpGGyxlwszE1DH0ZjiLEzVR3p6VIxssf0AsfGswbT0KUk6w6LkTLbAK8BBR?=
 =?us-ascii?Q?qxwZibovam9XZIttPaQfpkBGIdbdeD6PXdblig03RrIG4NqL8p28BktA0HTg?=
 =?us-ascii?Q?Ku5snYEgq5ePNh3OoDpXxYnE6QLE6ebXNLOV++v8DfoMQm72/RIRPiDtqxmF?=
 =?us-ascii?Q?RjBp2/42dUQgyeZnMmHYkgEJOsZCdvUP6hLsS90MF2aHbEHjkHovH80bRkwq?=
 =?us-ascii?Q?bxG7ZrCOweXH+BIka6JNTXhInULldSXJKNXM/PhCJMIWEqKJwzX7xgVLtpHq?=
 =?us-ascii?Q?uTJ15lnbVv9kDqpWN/tSOTdGBRsolE0S/0W7km572r8vj+TuJ9oBzjSBC17v?=
 =?us-ascii?Q?4vDFw+G+1m990VI8ITboc+iYrWEcLj7Sq4TUkzHTUoaJLDk5VYW+89FiWmOn?=
 =?us-ascii?Q?GYzeV6kQP/qDW3jCyPTa9PSSq8pSFrM/DeAc49hqa5xNIgQnD8zuT6DetHyE?=
 =?us-ascii?Q?BkkxuPj4PrMfsVbDhjF7UWCbQLCbJrmrVMyKVK203dt5AQx+Fg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ab06422-c3eb-44d8-6efa-08df57d409ae
X-MS-Exchange-CrossTenant-AuthSource: MW2PR12MB2523.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:13:51.9843
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6988

> > >>> +static void razer_pwm_remove(struct hid_device *hdev)
> > >>> +{
> > >>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > >>> +
> > >>> +	hwmon_device_unregister(d->hwmon_dev);
> > >>> +	debugfs_remove_recursive(d->debugfs);
> > >>> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> > >>> +	hid_hw_stop(hdev);
> > >>> +}
> > >>
> > >> [Severity: Medium]
> > >> Can dropping PM_HINT_FULLON before hid_hw_stop() cause a use-after-free on
> > >> usbhid's URBs?
> > >>
> > >> During HID driver unbind or module unload with USB runtime autosuspend
> > >> enabled, __device_release_driver() does not hold a runtime PM reference on
> > >> the parent USB interface.  Calling hid_hw_power(hdev, PM_HINT_NORMAL) drops
> > >> the interface usage count to zero and queues usb_runtime_suspend() on pm_wq.
> > >>
> > >> CPU0                              kworker (pm_wq)
> > >> razer_pwm_remove()
> > >>    hid_hw_power(..., PM_HINT_NORMAL)
> > >>      usb_autopm_put_interface()
> > >>                                    usb_runtime_suspend()
> > >>                                      ...
> > >>                                      hid_suspend()
> > >>    hid_hw_stop()
> > >>      usbhid_stop()
> > >>        usb_free_urb(usbhid->urbin)
> > >>                                        hid_cease_io()
> > >>                                          usb_kill_urb(usbhid->urbin)
> > >>                                            <-- use-after-free
> > >>        usbhid->urbin = NULL
> > >>
> > >> hid_suspend() calls hid_cease_io() without taking usbhid->mutex or checking
> > >> HID_STARTED, so usb_kill_urb() can access a struct urb that usbhid_stop() has
> > >> already freed before clearing the pointer, risking memory corruption or a
> > >> crash.
> > >>
> > >> Calling hid_hw_stop(hdev) before hid_hw_power(hdev, PM_HINT_NORMAL) keeps the
> > >> USB interface active until usbhid_stop() has freed and cleared the URB
> > >> pointers.
> > > 
> > > This initially seems plausible, but then isn't it a problem for almost
> > > all USB HID drivers that call hid_hw_power(..., PM_HINT_NORMAL)?
> > > This driver calls hid_hw_power(..., PM_HINT_FULLON) in probe() and
> > > hid_hw_power(..., PM_HINT_NORMAL) in remove(), but is this any different
> > > from the many drivers that make the same calls at the start and end of their
> > > "write" routines? (e.g. appletb_kbd_set_mode() in hid-appletb-kbd.c)
> > > It seems like for those drivers, a write followed by a device unload would
> > > cause the same issue. I would expect the USB HID core to prevent this.
> > > 
> > 
> > Other similar drivers in drivers/hwmon/ don't implement calls to
> > hid_hw_power(); they call hid_hw_open() and hid_hw_close() instead,
> > which handles the hid_hw_power() calls. Would that be another option ?
> 
> That takes us back to v2 of the patch and its races surrounding runtime PM:
> 
> https://lore.kernel.org/all/SN1PR12MB2528EBD01B6FF61D035BB5D2A5552@SN1PR12MB2528.namprd12.prod.outlook.com/

Okay, seeing as swapping the order of hid_hw_stop(hdev) and
hid_hw_power(hdev, PM_HINT_NORMAL) doesn't add any complexity to
the driver, I've posted a v4 with that change just so the patch can move
forward. I still think this is just a workaround though, and there's
a deeper problem here that the USB HID core should be taking care of.
I'd still like Jiri or Benjamin to weigh in on that.
