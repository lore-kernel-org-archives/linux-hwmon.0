Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797174286;
	b=EFZCqGFtlt9TA4cIsWg7N19/kVql/5SbzgugkZE2cuMA0lFg9JhJcIrTD7nH9OPDzk3d
	 uHkfRJyyVVtOmznDya1xwz9Dsd2N3oX0ejdJWqRifF+G5lX8wyJTFjVtLavFixS8Te/cF
	 okXGFE4AiTvVka9UVbymgAmRdMqs0iOUrKw7wF0Juoy/rHsQeLidAxMx+Ji/uRheLlNr/
	 +cWHcip/bEZ7EiM7a3KtBg1XNgcf18RVMCsV90arvGFchbbww+pIdp1rO5imyVvSwGP28
	 XZj4lVO3PG19y31TGETyXrhQ76wc3MpuQjwWvfo4fdw4GBimPZEyXfx7RXth6k2sRSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174286;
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
	bh=7T6F+hJMPkXlGsJlYiDXA4qAJA4HsoHmNgO9PwqgWxE=;
	b=W1ak4gmk+NS+FLj/+Y18jqE02UgZQxK0y/CXjECB8xv74T6v5/r2JGyT9CfoMr56hQ3r
	 GxM0zfHG7v3Le9/nroY0EnuMib9z85521cYifQgAjZPSNMHEq2cR77qbQsAPamfyn6d2M
	 ppsdl77LUHRNEs5085fRZzVKhcyx6Q/tBz4tMWPF19XfSOFAH1a0I60BwZk5FKJWIkDNI
	 NSjg6PCjY1tRos264ebMS76H7MXc+s0ucd/wNV03D2dJv2uOGmNyrvRjveMgxKlQixMu1
	 rNGo8UYtRJmR6SH2REZ1zhQV6OUlmfmaQf0bBr1yhbHhW4qMTs3Zxu/jQSE0stCDRNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rvzsi+sl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.18
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010018.outbound.protection.outlook.com [52.103.2.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C87606A31D;
	Sun, 13 Dec 2026 15:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rvzsi+sl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BxP0paGEd+Qk5l3YUF1XazWinBjvG/hKlIMR8d6NpAcbBEICWVcaEcGX5gnySdi4/X73rBpOb/WI3fVJe4pWNVrPYtcl+wB8V6mTC/0u0NMOy7GtZZ9MF+a53Kx4Z0MbTZNog+wgbk4VPMLDecFoG22BYu+AqR85P6NF+M3vH3sMOICp2glEx/pLmfp323MYB7kCrK9A5pv4F+VfWlIzny6b51M6AkN/7DAot3oMHNE8esvWk5CwDUlyE8LNjc4Xk0UTcAWi+2oZK4DTQTyobcjYhDofA6YmDSfgRHe8QGL8A1nZYvLj+Bo0BhyB6N9aYa6fOcFn2EvYsTOIu9jvrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7T6F+hJMPkXlGsJlYiDXA4qAJA4HsoHmNgO9PwqgWxE=;
 b=CAqUN9qD1qfxz4JyrlfCwj+5VJVdQ19g8lWI6aLyFMgOYcwZn7LaOPpzFGJcsQ6QhXa9UmWlqfhaF0popq8CmXrzIdX9U7O/+wpfSSw+GSwtLV3Af2RjGvMMhVoZ1SkB+3wWx7dJoq6khYs8mnVwuD9ocOvPf//h9RtasstRIixEje4P28hY2T2qlgv1Ov+KiPI8H+tESnTJRjf10P6Gc8+1x21PI3I8Y6BhkPKZVF1w4J49LWhMasVkutz1JBKnvA9213gU3Wr8q6RrypL2uq75Rhak0/U3qljK61NN6wGjzpaURbx3XADR0x2RlhGVFGbEBCtytzGeCagL0Q+l/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7T6F+hJMPkXlGsJlYiDXA4qAJA4HsoHmNgO9PwqgWxE=;
 b=rvzsi+slWb/OzZvdMDqOm2+6kZXCghDtv/6mndL+Wa27W3lWdFGgo6xCtiXSr94985sC0MRR8JOlTDq3kq6utaAcjJEDSDxm+DJngnI/5kXAYLVti0Y4MgabJdQRrezbfudeAG2s++Qcc6kFi2wGycT8CtJzwwKaSAuvoy7vK28+ymt0S5qddFMA5daQlep/SlFl/bVUkYQG3url5RyzKPNgq8k+PxLT0RcvQBOGlAm1VSdvwKHE1Pb44cgJ+/3flI3FQe0/kJ4t2WEKEhTxAx3dgQuy6EGvjp7hT8ZZwTXAyFLhfHkLVaLURI2tVSyE3WlwSALvcRoq/MdBxO0qVQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by LV0PR12MB008041.namprd12.prod.outlook.com (2603:10b6:408:3f0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 15:04:43 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 15:04:43 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun, 13 Dec 2026 09:04:26 -0600
Message-ID:
 <SN1PR12MB25285BEAE784C35DE6B4CBBBA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5P221CA0002.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:1f2::27) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261213150428.435386-1-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 858544cf-12e3-4667-dd1a-08df592a6908
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|24021099003|4140399003|25010399006|51005399006|260925184616899003|19110799012|8060799015|5072599009|23021999003|41001999006|5062599005|22091999003|24121999003|12121999013|1602099012|10035399007|40105399003|26121999007|3412199025|4302099013|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?G1lN0ka3isp5YkPab2GDg4cCegp3FU+XAPHGRc/8KpoQtKVj60QiM2/6Dr/T?=
 =?us-ascii?Q?WdDT/13dVP1RV1WMyW/XQDJ4f5eyMYP76YxFd/K0DxhQXUh5VZ/GOscVtG8z?=
 =?us-ascii?Q?V5IX3+MWpaEzPu5r3+GkmEBhmHO7/WvT3ekGzROKeharl3ySYsxy1Pxt31vg?=
 =?us-ascii?Q?G8xrTEwKQRNlBu+PlobIjeqXdrZyi5kTFmNhfpc8C/3geN4el1dSDLn5VwK8?=
 =?us-ascii?Q?J5L1F55IhroqZpQpI63oUc/VlC6R2MhEIzun1EFRkoViQPXEKEHQy0niQdEo?=
 =?us-ascii?Q?7uIGZYwgbzfIisF6UZPOYtjANcHRUcB4GsDYlHx4z4nbWiva85YmT51OSY4u?=
 =?us-ascii?Q?vVXS9ZxEsCIXzJ0X6McX7QLoCUxBfr6uswXj2P0+xKRyM+v91k3+7dDWR2gS?=
 =?us-ascii?Q?xnATXjQMenmkksiShdiyJlSUdakkKgPAROvSt3SyB2QMDA/dacnFvK0Vg6tF?=
 =?us-ascii?Q?prO9Ak/Nd6Lv0NjRVIz0EgMqVI4msfag4oaup6BAC3PpdIuaWV3uBDYQd12l?=
 =?us-ascii?Q?UJVoCQ+haqPVyjooAHvgp6gr20zZeimHIpxps2ZD4yrzFHs1Bn8Z94tiwTit?=
 =?us-ascii?Q?7b1RRGKuZtHoTb8zMPS0w7rfHytHOsD4NgIo9uX+4RNf/ON1PrVId8kYQx4z?=
 =?us-ascii?Q?7Xb5WjhHrLetbJsOid/avtzOtk3T15nmz7eZlQovGB2nrYIbFwsCcdJps6UL?=
 =?us-ascii?Q?TaKKKb+d5M2pJaluv6y1PhCrH7HDSvY/6WPjM/N/7tzpFe+7y/KtteP9wCLL?=
 =?us-ascii?Q?FNjccqxGMprmXdYwG9OuF50+MI1G0Wh0uU7twYJhAePFxZPKkc7PvtSKqaG+?=
 =?us-ascii?Q?3l83lHU4RRyJCtLnkyDGDG0C8IjOp9x0OjeFye9rFAN7ECsUETmU0bggRjVu?=
 =?us-ascii?Q?lNvQTl8SAn8D2qVof+0r+EVU+EpmRBjRBZtYn7zRWV9Cegy9cjVcZLNFV/fK?=
 =?us-ascii?Q?bTwdFUstZk0YA66/mylxS2RIz7TREqSTYHD7Xoed/mJewtDJZbmPwiTugpeF?=
 =?us-ascii?Q?xltkh7lXLhUxPzPPISKzr8r0Cmj3pZIF8+BpkYa3cOBf1dPAJtsRk9zMK9Dn?=
 =?us-ascii?Q?wBpkzpE1uQDkFNgwqo//mkm3juw4Ayt5Z8flQTdyDEJftRzX13X1RCZLvtem?=
 =?us-ascii?Q?WgJ0DSNuJd+T12jEaDlFWBtDIoV1nx1JiJfI+0+7SEdUQImbZth9r+KEcw8H?=
 =?us-ascii?Q?ZWMlxfw4hLX+A514?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ieNPeDpc/JG20VWFin1Rq8mKQ/TC87QnlCd7XV340A8e4sxJpC+2T9XLD3OX?=
 =?us-ascii?Q?X8abGteGEoZhlERUkK+lEs985e7u8Uus29TU3sqIM6Jfa1J0H8uhRPO8SHUQ?=
 =?us-ascii?Q?8ahefKIRJnUrL9Bt/BWlWsqWjDkGqtT+3eV93NAMvm6s0u2KCgZzMF87681t?=
 =?us-ascii?Q?b43AaV2oY3/bI8qRckdgV0eCkhbTO3qmHGSMjPXH1Y8emP97X315cOGoDnJl?=
 =?us-ascii?Q?bySjjsCK4o30udmbsMPsAnYoKcdzK8ZehodEn1rwYR/jhH/MQRkwvmGGWCIM?=
 =?us-ascii?Q?Wi6AU878P9/90UALYmL2CZ4NWR5PaDBlVtY7D8UN7gWRm9KlUGSJ1nzm8dtX?=
 =?us-ascii?Q?7JoF4p/T/Poq0o+FJQVOOGU3+3lAheIZ/XiFeDIhnBqb458FrW+kOtUDeCQz?=
 =?us-ascii?Q?/0bhFN4i9MyNYQqO7eZVv+qWovgUC8ucpSHmlIiYHp5EJOqF4C1DVWYVbMSA?=
 =?us-ascii?Q?63bWm0VaSsy6+k0+od7i10BJpdod+7gVFhwhG8mrSIE/bVqn8e/sjNGd74+q?=
 =?us-ascii?Q?Cqa/p8xD5h2EilKoQ//D63s6ONxFWWjoQp+ldiy116RMjNypOacqNYm+6U3t?=
 =?us-ascii?Q?Saoc6X3kXAeaeR2WRyYjnhR3gy7gTjdl9oZPiDZpjRwjzrwc+LPIfMLe8jot?=
 =?us-ascii?Q?qCEzAmHNQOBZnnfU6JwSdNnxpk2LJCy5FlrH0hV4Oe3gFtsw9z4xQmvZNIfq?=
 =?us-ascii?Q?aeHiOU/OpgPnqiv4lrKzzyh5cLmm4f+TAZPK/wkL/q3myxJDyWPnqvYGMZoJ?=
 =?us-ascii?Q?6QJ9Utesmhf0jcse4gouHbjWo0li8kQxFgVtvYSX+/SIHVSng8uUw11JGu4t?=
 =?us-ascii?Q?VaKxDLE4fUwtlMpS/vPqCbIYhaN5e/cEMA/CVVja77EoZVs587uBl8R7fyai?=
 =?us-ascii?Q?SJkxOnUU4ZUDdkxOYr7zRfSCRbHcWf2t1szIvVtabwug7rQbHsGzKLbrFSCo?=
 =?us-ascii?Q?6DBdyTiny3iJjLeK5EAWDArody+AEjN3rcHsV2d+H/H1hCRnmvn8153R3ez8?=
 =?us-ascii?Q?eUTbzrdOIjceuWvHPsGdZGE2kxNwOLcGgrrtozVIMmy/cQuF3dzmCYbJp2mK?=
 =?us-ascii?Q?qe7mPHN2xJdAaSfQjeNuSTnQXISAlf4ARyXx4HRzqC7bNIFWhmFY4uNG6czY?=
 =?us-ascii?Q?4D3hTETFNwLUDu1nGAwJ3gkI1cy3J0+pL9et1hpMmJ5X3wOC1eODRP92ML/a?=
 =?us-ascii?Q?O/eNHGwVRVohqk27Ir/6UcCLveWBeqWW8W383FLiQzry3gRVdADJIDX83DcA?=
 =?us-ascii?Q?sGMw/2vwxuEcZOYl4fjmoY+sb0idoDT3tSmlTjbYGCpcLfP2dA96JlYPYjSo?=
 =?us-ascii?Q?1EF3gKLkmCcHebIsniFx8DvEnowL0EFU9zHQPlYqpeTJu4aeYg9wIwn4gXK7?=
 =?us-ascii?Q?CysMEVTx9Rilb3byykoefPreNCDuVG2XSj5/L5v48mZCtPl0Wg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 858544cf-12e3-4667-dd1a-08df592a6908
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 15:04:43.1060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB008041

This is a USB fan controller (VID 0x1532, PID 0x0F3C) that supports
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
--
Changes in v7:

- Reverted v6, it didn't do what I thought it did.
- Switched to setting the razer_pwm_driver.driver.pm instead
  of razer_pwm_driver.{suspend,resume,reset_resume}

Link to v6: https://lore.kernel.org/SN1PR12MB25284B286818EC8F2C86779AA5512@SN1PR12MB2528.namprd12.prod.outlook.com

---
Changes in v6:

- Changed hid_hw_power() calls into pm_runtime_{resume_and_get,put_autosuspend}
  calls on the controller's usb_device, because we don't want these calls to
  result in calls to our suspend() and resume()

Link to v5: https://lore.kernel.org/SN1PR12MB2528DA7C9D0B2771173955A6A5522@SN1PR12MB2528.namprd12.prod.outlook.com

---
Changes in v5:

- Took the hwmon lock in resume()

Link to v4: https://lore.kernel.org/MW2PR12MB25233A60C1A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com

---
Changes in v4:

- Made hid_hw_power(hdev, PM_HINT_NORMAL) be called only after hid_hw_stop()

Link to v3: https://lore.kernel.org/SN1PR12MB2528AFCFA9CF8CFDF73DECE2A5552@SN1PR12MB2528.namprd12.prod.outlook.com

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
 drivers/hwmon/razer_pwm_pc_fan_controller.c   | 560 ++++++++++++++++++
 6 files changed, 624 insertions(+)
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
index 000000000000..502c3b9a3da8
--- /dev/null
+++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
@@ -0,0 +1,560 @@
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
+#include <linux/pm.h>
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
+static void __razer_pwm_resume(struct razer_pwm_dev *d)
+{
+	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
+		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
+			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
+	}
+}
+
+static int razer_pwm_resume(struct device *dev)
+{
+	struct razer_pwm_dev *d = dev_get_drvdata(dev);
+
+	guard(hwmon_lock)(d->hwmon_dev);
+
+	__razer_pwm_resume(d);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(razer_pwm_pm_ops, NULL, razer_pwm_resume);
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
+	/*
+	 * We keep the controller fully powered for as long as the driver
+	 * is bound, because fans are important for system health and should
+	 * not be suspended as long as the system is running.
+	 */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DRIVER);
+	if (ret)
+		goto err_hid_hw_power;
+
+	d->report = (struct razer_pwm_report) {
+		RAZER_PWM_CMD_GET_FAN_INFO,
+	};
+	ret = razer_pwm_send_report(d);
+	if (ret)
+		goto err_hid_hw_stop;
+
+	memcpy(d->fan_type, d->report.fan_info.fan_type, sizeof(d->fan_type));
+
+	/* Set fans to 50% by default. */
+	memset(d->cached_pwm, 127, sizeof(d->cached_pwm));
+	__razer_pwm_resume(d);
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
+err_hid_hw_stop:
+	hid_hw_stop(hdev);
+err_hid_hw_power:
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+	return ret;
+}
+
+static void razer_pwm_remove(struct hid_device *hdev)
+{
+	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
+
+	hwmon_device_unregister(d->hwmon_dev);
+	debugfs_remove_recursive(d->debugfs);
+	hid_hw_stop(hdev);
+	hid_hw_power(hdev, PM_HINT_NORMAL);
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
+	.driver = {
+		.pm = pm_sleep_ptr(&razer_pwm_pm_ops),
+	},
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

