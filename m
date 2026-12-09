Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796827496;
	b=DVtT0lRhLziBMZLwIt5iOvpc6Q+C0eCsd83Rr2eP4mtPY1TnxT33nofwScAhjyf34pkM
	 nVDKFyJB8a+obtE4qcY9g92kmaZg2MbFhjNARrMsIYsyreyyq6ubqMBknAjCK4a2TuHvG
	 lN5XNnXATxF1NvrkpYOS0xNyHErErZgL1iIg5jLEQWAl4Z96vCT+f+gcW1BPIo89yJbyU
	 oJu6ZWGXZ6xG4TJz3yoZUfV5NnzIKv/r7HA9BiXy0Fkj2IRA8n6HJZ7dEld35exZkX+te
	 50lyrmIiCtWY1V9dvrnwZqCkoS0Ysw1eDQHvlMN0Ig+o6gWdu2QG0feZ1moXTLSnU/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827496;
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
	bh=+dNMjDZikDNZJ0BXuchUrNtPFLKCEhm9Q+R98sl9kKs=;
	b=sKteFyNsn97lZnMxqj9NGJIiV0mj7Tdr3OTCNTIFJvf3lg4+Xl4ZBoNOlhcvQuVhOKle
	 aMie9wcjMZPL5ayc3RWbibPgAs/D/YD5av6TOn26qD2Nz/vUDkDgwOQG9UySaOGYhrfBm
	 qCCqsualKguSwxXObfUir2TVs7r97qZuwx5l+2BVR0AUKb8DBopMnVgzvoNuuQCt3dUXW
	 /XOg2ZFNNEkpgGbiGWQ5UkAR4l1Zi4lWETPfDlCgc6fO/htrr251kWxJOBzWcVaRE6Qed
	 TlnInpM2raG7Wnz7GECBLN+jc5DpTjHvA2sHaWknPHibaZObxbCS0ibJSvCMwUj6c1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WyYQo82p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.86
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013086.outbound.protection.outlook.com [52.103.14.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163A9606A330
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 14:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WyYQo82p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lxymADfpYwEOIOBQlvy80lU5lmNCVABKQZ0wfmuFU4deCfdSW9aBc4I+HFWI3a+BZZtYG+9Ub5sGxoMClBZIusUSgQEDe7T6YoJpcFrzhOy/OUDT45R/J2OvumDHP18G7tPPw2/ngnn1eDW/s17XmnetGgt9yLor7ri/QuRaG6xIPOXLjY6laH3M4x9nIclXX5z/nOtmX9V+C7VRdIpfSIhNnakM5CYhLev5mHuo2NFL4vfmLAP7rV8XK9q/DEsbBXgjCyusMWM/eVuqHxKb14Dr2ZO82S/6OuDOvLG1BSeg2wPG90ilgIThKHzNQXesYg/p86X4c5/FkY6zN6zETg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+dNMjDZikDNZJ0BXuchUrNtPFLKCEhm9Q+R98sl9kKs=;
 b=Uh1T0qMs3z6+0gfRD98Xn1VC7tnzOk7y6jZ8VhH64Nd+3EOLP1kHX02wv0LWp/tY943W+iEWOeyjWKPHq5QVVIjKeXqi6XHIDKx62idBh3J/3j8Ws8n2yeFwhnWwVRCzUoOpTBvQ1zeHB6vWfx6SYZDNKT+ll9FE/i3eqg5v8z3826j6fMNSlYt8Q1yIyJgU/ZGVeq+DW8wSUDVGmDLrOdEx56m6+bOVWDganHXmZM2zCUWye/x1AzuEK7sPTk16cQXE774sPmHsXYSqU8dmV6lSsVdhyDXkmOORg49DkSlMpvc0fqIBeWS1Cbn85tehrZ+kWr9XGAPTtXN9cUSB0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+dNMjDZikDNZJ0BXuchUrNtPFLKCEhm9Q+R98sl9kKs=;
 b=WyYQo82pHy4jryd39tB3Y4R5Pxitag/iEv+TBOz5ctzb2czNCMLwEL7mfVWH2AEZeGMRxCIb6oj/vozLx94dNbzruOf/VkZF4pXnVnY+dNUfbT3D1A+e7w26DYE/V5Exd5A1IEREyDFRSR/epFQO/Gr9l+O3TotSZLtQFV+GvNPgWq2yIEHAcZvtUmNnR3y1TOciSQMNVUUitbx1pKaWSRWEDQb4gLoVAmbt/2sBqJztUfwAMQHiwWAhIIIRnSgOesUl0UtKzNxzEuu3bFJtE+9DhDgkr4VvHQcfRb1uybVPXGr1ow4gszcLMvd8eY8lQEi2VbCdIaC5C2hng2VHGg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by CH2PR12MB4214.namprd12.prod.outlook.com (2603:10b6:610:aa::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:44:53 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:44:53 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: sashiko-bot@kernel.org
Cc: chernyakin.victor.j@outlook.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux@roeck-us.net
Subject: Re: [PATCH v2] hwmon: Add Razer PWM PC Fan Controller driver
Date: Wed,  9 Dec 2026 08:44:45 -0600
Message-ID:
 <SN1PR12MB2528EBD01B6FF61D035BB5D2A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-252525@kernel.org>
References: <sashiko-outbox-252525@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH5P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1ef::26) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261209144445.242506-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|CH2PR12MB4214:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c2a28a3-0cd4-4e62-b171-08df5602fc04
X-MS-Exchange-SLBlob-MailProps:
	Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIICt60U77WeIQSEPqGTwHhF/Fdm+uOBoWxsBE1yQ0ID4tBapi0TIEICNQbAESTIeqAQHcWTXeiW5strSxo/WdlAEiwkFzKf9yd17Rq+UKNjMZPqAuI1cw9g0Yg6KQIjdiHspiXOyRUNuH5EHkDuRzybcNhLVzQajSmc8bdQ+QBNjxtbzWZBdaHN53KYlxsY1S8C4yUXq0HO0ZqC+p0Ug8ZmOdChSDGREASpx+pG6+Huf0tciiz+CfAGQ4tziLiSnWSY11eHx7nO8YCnz0jtsz3j/ZbasRjUN0kouXVzrNPkKF4aUuIvtxpg9zDFKPJTnH1iYm+XKebs94JzUfJQWtf/qtmr26n6FX+KMt2TPB4ctGp5O25sbWmW/xI1twNg4Hoxjwpb594Qs3Jj23C3ZcEwcuA0rGm+8sZueFIKfMCLg2sbTlxIaDHbKGI5dmiQOycTQ07bTKPO0TYppemmHKnTvzMY5LS2CVRR1bTPnGhx3NG4D7/kQJOMtWOkBZssPHI8WSsH/iqg+72+S/aGcrGlwLpXWx+pV0Nh56l4NclX6oXZxZguNdJ4TyZ2hFFX8vjZwXdrhSMqoDRna8Wn0qco+M3cruxPeLA4E3tVc2g9hzGY4c/KCQIndsSqeTnT1OKl1SPUiuSAYvQZ4Ry5lyXnkGIBHR13S7PQSbZ7uscp9hs6boqvZZBYt377+SWdh6nvCsY8nyIYBaLT05ty1Z4ZLfMQ7A7CZaOmlHg5dhS7s=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|22091999003|23021999003|24021099003|15080799012|5072599009|260925184616899003|25010399006|4140399003|8060799015|19110799012|13031999006|41001999006|51005399006|40105399003|26121999007|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Mf6JvGpyCPic6rKnlHl8CM3fevayz0Cj6GBZ1qF55+egIjj884KvizecC8nB?=
 =?us-ascii?Q?jBU0qTDlzuM4KsYd6//+zeaclL2wzwL+1XEV85Oik6+zO9Ny6ov/yka380/K?=
 =?us-ascii?Q?dsa0TLrLoOyE2O7szD5aKImW8fyblVG0yg1iMsMl33uluGRKKtUo78E1qkJl?=
 =?us-ascii?Q?Ako2s3a2RItnv+wS/I0GS9U3UrcE0WvQb5XabCTC6pfWidoDjHjKg2zbATJG?=
 =?us-ascii?Q?JvHFRaVY3klJDH3b6nSkfgkTEEHib/OklfiHAgSt10EDxDAaVdY7Rv7eDl4A?=
 =?us-ascii?Q?OxjneC/AZ2XPyOfYyPwCeGCuSIklZVNwHiWtyg0BFJ3kyvm7Vkr+CIiptYfO?=
 =?us-ascii?Q?4MJjxn4mBw1QvfGlyEeGF5sO7b30mSCdGmlZjvVYIiK2D+6DzbrY1x3JXj8U?=
 =?us-ascii?Q?+fWPE9tAgmakQaoP+ZMXBLbziNJ+7kv3zYb5f2ech5lrTOymDXyVQgfNcBHv?=
 =?us-ascii?Q?J7jwKrTY1jNkGCjX7hRFBruPCMMbTcZn2rd1y6+y1jaTjO46VMYE+hQ2r64x?=
 =?us-ascii?Q?+187TMevMzyE93NLctFr0JyrMwhRBeVzKYuS3bNdiOau9SaV9zp+4pMn2AiP?=
 =?us-ascii?Q?hyYH0UR6oQIPG+F9JTIpS8g/P3/6D3LkUTuLHpjn1NCWIDznVHdK2r8N3fXW?=
 =?us-ascii?Q?MM4PoGmoVv5RqHp8vOjLsFQBQYwwx6KzsIv42zc8PgS3nFXJnaUIrw7LOPq1?=
 =?us-ascii?Q?jUdYe2AxSZatPxHd1vNzbF2JplbtfJ/tEWMSzpwk0a3W/i4vKfjlufIO0y2e?=
 =?us-ascii?Q?Gupfh7QlJE/s0kellg1yFQESFrdZW1xKLJ8NUoSU17PmQrK4eJ21mZbaKrH3?=
 =?us-ascii?Q?B1jvF/p4lcT9m8WL6M22XtiPdc/izOszRx3mpfyvt4b1YXvLMEoTPdCfUcWk?=
 =?us-ascii?Q?XFW9kSD0r3zdWKZND9A4f7cJ++K6wW8Bn5aaial58m1v26j6fJOHlCQpNNn7?=
 =?us-ascii?Q?A690ECBX4LqIPQBaqj8qUbOv4zYA11YYass/nyrHHe2axjnDA7tdrlsYDbep?=
 =?us-ascii?Q?2BPjMf5C5X5neKF5m73s9dhybIxy0pExBo2HPuF7CDv7W5K0HKLcxFaGU0I9?=
 =?us-ascii?Q?8eZsnmMm59yFTnEcEn8QcQg0rY+lDVF0DjCIra72JkaMEoyIXa1lGTl28DLb?=
 =?us-ascii?Q?qqABcaKG6Fg1?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A+d0zfTA/8/frTKKwazSFpBWnVszlbj9A0DBs+3LE+IrBPZT2YTRCP6g9EQb?=
 =?us-ascii?Q?Alz/+f3v9DJBUCmMIFUvmonttDjC10jy9lk0sYASYa2YFw+t2QOe6V5XwM0C?=
 =?us-ascii?Q?nuH7e65ZyqbfKRI5KezIoR9K7i6mB7OFl0SfbJYlmjxIhsoMOxa3kuru4D5r?=
 =?us-ascii?Q?M7tEgiDfA6mfDHQYnkkWj4KbA2K9lfpi3cDw4hq0Ku/GmmJk+BB+jNN3uOwx?=
 =?us-ascii?Q?2xOK2CMy9NnSlltRna6H/TAnw6n01zZxYRD/STJY7n0Nb3CdK/+/IcMiRwLo?=
 =?us-ascii?Q?WUtQhqerQXBH6rdOFRCSXoWp43H6iVDpoxYbaCyp+r6+ak511Hmm57XSw8rh?=
 =?us-ascii?Q?plPWIqMx3+ybfjh2wPDv7rczQUmAL2UJIkVVK13oZOtp16CDXsU9KEv8GVMF?=
 =?us-ascii?Q?IE28CsMJOAGpsiPq/Qzj2i2Vtrfz0XHKROoZKPRRTnM9kR+3EIePLYINW0sc?=
 =?us-ascii?Q?l3VKJ1Zjylj1gHVcKgAihlaN2Bvw8xz031mPHcDqOPEVQ28Gln3qVhQ7/Bd8?=
 =?us-ascii?Q?L6BVgMsHB7z750xOeJgqIytfq+KEs8wGNjwPs9K3vQhnMeegEymLPCqVuQ0M?=
 =?us-ascii?Q?1cYvzKqaYb+U+YZZ9xBpkHJW1k9peWyvE5SB2+ORiwS5W12DPfjpCllQI6FV?=
 =?us-ascii?Q?Cqp8Oc2+RvtkSCC4YQWkPjVr9roWNgLRARFWEa6tW42XofFSUd1uJjknsGdB?=
 =?us-ascii?Q?Z2Dmh/Kers/PhIxstsXnuowQUld+ubA/YowqKKPSxxcKHiNefjTqaJ3X58Ur?=
 =?us-ascii?Q?mVtuukyAD94MN9vnB9bSQZsVfk2GXJylVKhRaQiRUrfOSSHMjsR8gHx97F89?=
 =?us-ascii?Q?PmwBd4hw8E85/gmagyOQ3nQGi+m1BszUyRnLZ720MDqkwaFyGPX+cnbOBrTV?=
 =?us-ascii?Q?Brns7pEKXKdGHuzZkaL/AoTpnVuyVKG7qmcaJdG3435Nok79Cm1picsL2Nss?=
 =?us-ascii?Q?ybRbqeEIOL+a4eLLp+leDnIEg+6KOt5vyc0oi3pnQXtFkIQMqlKF00fgcAmJ?=
 =?us-ascii?Q?Ta+eG1lBBjpbJVHBvu1/I5GaIKEqHZZuGGARga1cAu+/pUmIOPk7DfCPoflq?=
 =?us-ascii?Q?n26SRnSHW2WQBqHSw4oTgmTm4/XwdIBAXXRMU0LAsfPRx3NkRanOtxU89cq4?=
 =?us-ascii?Q?eDgXNANb9j7pvauPKszbqPLrKveCF6K0z5tuH61mAxWonWPIBbOwHekMDgyP?=
 =?us-ascii?Q?nkhKAkH3OyQ5WHN9iAPunn8Etr1vbXSXoPeYEvkS97ZqwaL3lG1rdl06t0T2?=
 =?us-ascii?Q?grEaNCdwzhHTon96W6Z4PeDOt3OmJUXVBQNFuDsCoRts/nODz/9oU4NzdbJ9?=
 =?us-ascii?Q?2QGFuqwCkW3EZn6YVrd721BJJViBF33brTYcPpfjSK8gd3i+42XLxEmIQCN+?=
 =?us-ascii?Q?0OQFjFkvFhLv8rVBSWiMPCEI6OtVrb3Zt8V/pZSs08897//J2A=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c2a28a3-0cd4-4e62-b171-08df5602fc04
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:44:53.3636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4214

> > +static int razer_pwm_send_report(struct razer_pwm_dev *d)
> > +{
> > +	unsigned long timeout;
> > +	int ret;
> > +
> > +	++d->current_sequence_number;
> > +	d->current_sequence_number %= 32;
> > +
> > +	d->report.sequence_number = d->current_sequence_number;
> > +	d->report.checksum = razer_pwm_compute_checksum(&d->report);
> > +
> > +	ret = hid_hw_raw_request(d->hdev, 0, (u8 *)&d->report, sizeof(d->report),
> > +				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
> 
> [Severity: High]
> Can hid_hw_raw_request() fail with -EHOSTUNREACH once USB runtime
> autosuspend suspends the device?
> 
> usbhid enables autosuspend via .supports_autosuspend = 1, razer_pwm_suspend()
> unconditionally returns 0 for PMSG_AUTO_SUSPEND, and usbhid_raw_request()
> submits control transfers via usb_control_msg() without waking the interface
> or setting HID_CTRL_RUNNING.  Once usb_suspend_both() clears udev->can_submit
> and flushes endpoint 0 (which can also happen during the 10 ms fsleep()
> loop), every subsequent fan[1-8]_input read and pwm[1-8] write is rejected
> with -EHOSTUNREACH, and failed PWM writes leave cached_pwm_might_be_stale[]
> set so later pwm[1-8] reads return -ENODATA.
> 
> Rejecting PMSG_IS_AUTO(message) with -EBUSY in razer_pwm_suspend() or
> holding hid_hw_power(hdev, PM_HINT_FULLON) across probe to remove avoids
> both -EHOSTUNREACH failures and lock-ordering deadlocks with hwmon_lock().
> 
> [ ... ]
> 
> > +static int razer_pwm_set_pwm(struct razer_pwm_dev *d, u8 channel, u8 val)
> > +{
> > +	int ret;
> > +
> > +	d->cached_pwm_might_be_stale[channel] = true;
> > +
> > +	d->report = (struct razer_pwm_report) {
> 
> [Severity: Medium]
> Can razer_pwm_set_pwm() mutate d->report and d->cached_pwm[] concurrently
> with hwmon sysfs callbacks?
> 
> During USB runtime resume, usb_resume_both() sets udev->can_submit = 1
> before invoking usb_resume_interface() -> hid_resume() -> razer_pwm_resume()
> while userspace is unfrozen.  Because razer_pwm_resume() does not hold
> hwmon_lock(d->hwmon_dev), razer_pwm_set_pwm() can execute overlapping CPU
> writes and USB control DMA transfers on the single shared d->report buffer,
> violating DMA-API buffer ownership rules, clobbering newly written
> d->cached_pwm[] values, or causing spurious -ENODATA on concurrent pwm[1-8]
> reads.
> 
> [ ... ]
> 
> > +static int razer_pwm_resume(struct hid_device *hdev)
> > +{
> > +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
> > +
> > +	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
> > +		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
> > +			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
> > +	}
> > +
> > +	return 0;
> > +}
> 
> [Severity: High]
> Does razer_pwm_resume() race with hwmon sysfs I/O on d->report and
> d->current_sequence_number?
> 
> hwmon_attr_show() and hwmon_attr_store() serialize sysfs callbacks with
> hwdev->lock, but razer_pwm_resume() never acquires hwmon_lock(d->hwmon_dev).
> When USB runtime autosuspend is enabled, runtime resume or a failed
> autosuspend rollback can run razer_pwm_resume() while a monitoring daemon
> polls fan[1-8]_input:
> 
> CPU0 (sysfs)                    CPU1 (runtime PM)
> hwmon_attr_show()
>   lock(&hwdev->lock)
>   razer_pwm_hwmon_read()
>     d->report = GET_RPM
>     razer_pwm_send_report()
>       hid_hw_raw_request(...)
>                                 hid_resume()
>                                   razer_pwm_resume()
>                                     razer_pwm_set_pwm()
>                                       d->report = SET_CHANNEL_MODE
>                                       razer_pwm_send_report()
>                                         <-- corrupts in-flight DMA buffer
> 
> Interleaving SET_REPORT and GET_REPORT transfers across the 10 ms fsleep()
> polling loop corrupts the shared DMA buffer and sequence numbers, resulting
> in checksum errors, -ETIMEDOUT/-EIO, or parsing another command's reply as
> fan RPM.
> 
> Factoring the channel restore loop into an unlocked helper for
> razer_pwm_probe() (which calls it before d->hwmon_dev is registered) allows
> razer_pwm_resume() to serialize with hwmon_lock(d->hwmon_dev) and
> hwmon_unlock(d->hwmon_dev).

My goal is to forbid runtime-suspending the controller,
because as long as the system is running, all its fans should be too.
I thought that simply not opting the driver into runtime PM did that,
but looking into it more I guess that was wrong. I'll go with the
suggestion to add hid_hw_power(hdev, PM_HINT_FULLON) to probe(), that
should address all 3 of these issues.

> +	ret = hid_hw_open(hdev);
> +	if (ret)
> +		goto err_hid_hw_stop;

> [Severity: Low]
> Is hid_hw_open() needed here when the driver communicates only via
> hid_hw_raw_request()?
> 
> razer_pwm_driver connects with HID_CONNECT_DRIVER and defines no .raw_event,
> .event, or .report callback, while usbhid_raw_request() sends
> usb_control_msg() directly on endpoint 0 without requiring HID_OPENED.  If
> interface 0 declares any HID input report, usbhid_open() sets
> needs_remote_wakeup, starts continuous interrupt IN URB polling whose
> reports are silently discarded, and adds a 50 ms msleep() during probe.

Indeed looks like its unnecessary, since we don't care about those
hotplug events. Removed in v3.
