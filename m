Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796498413;
	b=2ag8e5w2NuO2XzN61y8lR0slYgjM+pg9M2Cvkczri2yG8grIdM58OZsrjZINN1wJASZP
	 S7nrZMHFZJYypPGsFEWO2ROMRNOUpQyoYz5eFPVpXJYgbQI9AmLKOFQ5L5L3qPB9dF/lb
	 0jGqvYTd+3cFzRw6NpCHUS7Vu7OMBtobS8RO83N7IyTFfLTfD/eKh7K93ZyV9xUCiN63Y
	 10GyBv4uyyD/RWqeaAQ9G8oXUZrs83kapgC6xANBrnjhO2/7NRwZyKQUL2TPPzyUSFXXd
	 DeTs2JgYu20VLwkIeLbcF1tinwUXyOcCi16XQ50xg8R6BzibcvDr2h0c4ArXVOjk9ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498413;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=G3mtSu6ly22WK/HIPTv4vY9jE/aRsNGw3JbZSwtog08=;
	b=AY37FWUhou9s/H0jtGNsl40DHVWcHP7m1vd3UJwq7n3Y3HVG1RwYDVr+0/oviDiLT1+y
	 hiqNe35EdhLkl+sAuPm35pf82wxylbcJc5bm2na6DjgsXDnTn/g0oGNkH6nqSJnU33Kxa
	 hFTGg3Y17HjqatFplagvPM32tSZOfNJ08PB8WSfFm2PYQT0KhjmfAEyqmaIowi42VZdhe
	 D8wAH3tNH94XGuSUjhntW1FSzTKW+FGzN2stceYf0DcSudOEAYXpNa+tZod1pxjM+/Rc+
	 3H13dyJAN9cul5AsqUkNBjNLUISOIgHiMbBRZJ+SnOCSmzxokmjoEtc2tsDPE6WEZlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dK7RdcIL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.88
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013088.outbound.protection.outlook.com [52.103.20.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A4D606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 19:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dK7RdcIL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mb8NWh2ScNiwolCoAOfiTeakyi+j7S7kfcavDiOz6kRClNqjUmXu0VrsqgEn6h4W3APOeE9WQlzu0aFxVkovNdfQMg6saKeprHSk/FwTMQR+GQ2kGpA+Y8y70CPNtRbF6B4SUtBXF9aKNH84ZEtGV3ukv5Ieq5pxvU/9SJ8iRHBp5fL3qBu+/UcZt7m8o0J8gmyKT4pdHZutaT663wYdJaJ03NmpSoL0BzwnMu7m5aUZgEu6Ca9pOuOLxfywKu4BHmnyACbObd8LFVplSByAvKwE8as+m0LAMRphoL4F7xLPuPhnUn2kPhyxtA1ucPKbEbqi+Tvp3jLD79SM4XyWEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G3mtSu6ly22WK/HIPTv4vY9jE/aRsNGw3JbZSwtog08=;
 b=Fj/OmqyKtwmged8mqYjRWN9kErTjDt1geJOCZRGk8YZ0V1pMvJ8QnUsz7SJISIxFTpeYspjOBTkAH83L7f6XBfmVhBMCj36kmE+uz9m4A++cd2JuCL1egiVbly6BnfOJ6RRSfUevvgUnz77GVIZPvkQv+mP0YQe/Z3Mdzk2bAKSF16aS2eAJqGfBsqVrqg3tfMX6176FpSU8ODFRTYJ/mdk8Phc/wslfo3O/DAgoCQFrlNjgepSB2R7Hvafe9z9UkYu4xuwyg10UciWL8BnuOTXn1Db3RR+5Dx8H0xpRPkQUGmiM1p8N3TDH/wXZB4uDu1ftBJad68TbQ7yUXGTdLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G3mtSu6ly22WK/HIPTv4vY9jE/aRsNGw3JbZSwtog08=;
 b=dK7RdcILZ1BJGHuyKJ8uAugKG9RQ3rr7+xN0MHIh7ulU2VHHiJIL6Cb3KamXxwFtq8dcAWCfrEhqysIDO2VswUJ+RW39rxIYl/3VN+S1pGXBLq6No0lrhDTtPTWmAj0umcRexZxz2AmDKneZIK5s1ZBG6/yGqg3FurEVWY+39jlUPjPQIizxTeWxb8X3PtmOOTbbgfIpRQczDiFnmCBs4qmzu95PEq6xZtNdz7Yz07UivZGM+2VDMPZ8O6jhxK7+uZ3s+ucwFi9Tt6GrWgpFOWTtxiXR1MdC/Clo+M5wSCDLBbzlvh/Tv2/cDZ/1QwfDcNJPDhitzHDUl4dEo5S35g==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by CY5PR12MB6131.namprd12.prod.outlook.com (2603:10b6:930:25::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 19:20:10 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 19:20:10 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	niviuq@gmail.com
Subject: =?UTF-8?q?Re=3A=20Razer=20PWM=20PC=20Fan=20Controller=20=281532=3A0f3c=29=20=E2=80=93=20guidance=20on=20potential=20upstream=20hwmon=20support?=
Date: Sat,  5 Dec 2026 13:20:00 -0600
Message-ID:
 <SN1PR12MB25283E1C3D01AAE2B55DF21AA5492@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3c03c028-c804-4056-8c32-c4c1279a3003@roeck-us.net>
References: <3c03c028-c804-4056-8c32-c4c1279a3003@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR19CA0004.namprd19.prod.outlook.com
 (2603:10b6:610:4d::14) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261205192003.88440-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|CY5PR12MB6131:EE_
X-MS-Office365-Filtering-Correlation-Id: a3a63392-f575-4bcd-1771-08df5304c77b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|25010399006|4140399003|22091999003|24121999003|6090799003|8060799015|19110799012|5072599009|23021999003|16041099003|15080799012|260925184616899003|1602099012|40105399003|53005399003|10035399007|26121999007|3412199025|4302099013|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?dkM3cEVBbnBYQWJCbDN0MHRrVnBrMlNUTHBYZ3V2KzFtVXlvVVNJT2hubFJS?=
 =?utf-8?B?YkZJam1xU3hhRFYwbWQyR1B4N3VsYTI3dUFQNDVQUEJPQ21LWkg2ZmRWeFFq?=
 =?utf-8?B?Nm40M2RXNDlxMXpWeXlsb01MQ2xueHo4d0VMV3BSL0EyVmd3WGpkS3JURWl1?=
 =?utf-8?B?dGRobFhQS0JnekdCblFSaVF1RVoyTTBTVFVTazhuS21wRklwRlA0VDgyUkM5?=
 =?utf-8?B?ODRmbUhBZ2hNZ0ZFRy9vR0xYbGJzMEpBZXVoOXRkajRjcUtyaXRtOTB5WEEz?=
 =?utf-8?B?bEZHWFJxR2dteWV4UDVWdURpbldmQ2xzbCtDUGtzRGEweVY2b3p0cWpSQTlo?=
 =?utf-8?B?bXQ3Y08vQnpLdU02bTJFNXZYT2trUUk1bXJrZEhudWdIbk5DSHg3QnljNzRK?=
 =?utf-8?B?SkNPOUxjcFRNUHNmYlZUbzZaZUQwb1ErTm5pWmVlOFM1eGR1bjZMVVlXT1pD?=
 =?utf-8?B?QVQrbWpNVVUvR2hkTXZFNUlsU0RERWZuZVFiRld3WUFrV3BRZUdyQXVXTXRU?=
 =?utf-8?B?ckVrMVM0L1V2OVNnbW9VRVB4NnpxV2U1ejNKRDd4MHV6eFE3eWczZkdmR2Fh?=
 =?utf-8?B?WnM0Y0V6T2wzV0MyYXc4L3dBTTE0OHowZDVUeElZT1VLWktlbHF5Zi90a1hI?=
 =?utf-8?B?aUdHZmNKckxyNnZ2UjgrWWNOTWpxb0hEenI0cFRZVEJJekNHd3RhYXZNaWRL?=
 =?utf-8?B?NXdpWGlaWUZjK29MbkJnNUJtMzZ3LzN1TnFCbGVNTkFPQStBNEk2WWV5amFs?=
 =?utf-8?B?RmJKbENLb0xVVHZPVWFzajFyaFF6MkRIVkFxdnVVVGhtNG91RGVHSUJmSW9C?=
 =?utf-8?B?aHdvTFlPRFF6ajcraWUzU2V6WXVrbHlyUU9NdDZBV0xHcWFmd0w3L05tSmFp?=
 =?utf-8?B?eXFBdGZ6YnQxalZEYWhYc0RWRDl6R1hnT3JhZU9vZVFPeWZpdFI2dG9PWWFF?=
 =?utf-8?B?dUJXWnNGRzRYMWc0dmZqdW90M1R2c09xSjh3a0hyTWFJd2JGSVQrT0p6d3VQ?=
 =?utf-8?B?a3o4RU0vdHZhRmI1NStYTk5sSjU0aDlTMDhDVHVVL3RHQ3pQdzVRaXdyYkw0?=
 =?utf-8?B?MHdTT1JOZ25sTyt3SmRHdldrVGhXL1lyYUtwQW5ZbENIZHpGa25aKzcvWnpu?=
 =?utf-8?B?Z1hZeTk0cE85UVlTTG8rSktMcjNMdTE1WW9OeTVTbEtIcFdQMEp1QXZMSnFG?=
 =?utf-8?B?YTVNWjdZa2NDQyt4RjlCc3g1UFVUdjhvSVhiWjE1c2JHcWE2a29oYWVVaXhC?=
 =?utf-8?B?WCswNUdXSWxvaVVjVmZld3VDUHhlVy94MmJ1OTdiMXlDUHVTYzJtU1hiSC8x?=
 =?utf-8?B?bE1xSkZOeXRlUkNFM2t2dHcxUVhaWHdVcDVTQVNpNXZYT2k3UEFnUUg0c3FZ?=
 =?utf-8?B?ZWxXdWVBVmZRcUx2bW9wdzYvS1N5dXA0SytnMVpSOFI3bEhid3ZIQlJsTmtm?=
 =?utf-8?B?YjI1QlNEenpnU1Z2Y04xc2tySHFJREJFUmt5alBSeUVqdnMzM0UySXZUczE0?=
 =?utf-8?Q?G/GO48r8oxZTOTuUZXAfLczTlRP?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VFVBTnE2alRLOGVwbmo3Wk55S0NQTUZ1MUIvVWxmam5pWHBMMTA5L1ZndWds?=
 =?utf-8?B?Z0NUT2RTMzYzMTFqMTR1cUFJQ21QdTc0WnQ0eEx3YkNqR1dNd3pKNmpUbDFT?=
 =?utf-8?B?TTdmRXVKNGdtS3hUT3pLR2lyblZGRGZMVkpyKzVQNjUwMXBXM2kxc3FmME1u?=
 =?utf-8?B?cXhzbEdGcFI3ZzhKTjNpeUJ1TXJXTlYwMnh1MUJ0b2lIbStTSnBXV0pKNkJT?=
 =?utf-8?B?U2hmRXJzR2Y1NERPU25zR3BIYWlJRHg2UFA4bEsxQ3RSUDd4YklheUZnOGRU?=
 =?utf-8?B?UmxPaFdTRUtVODZaRFBnUW1CZkJMdE9oUGxIQnJwL3gwSnpKK2RVWGFpblpN?=
 =?utf-8?B?bTdYYVZyYTBQU05HRlU1TllsYlBndUtjbmR4c25JbzV3aUdSbjFMWWErWG01?=
 =?utf-8?B?NjZucTU1a1p0ODB0dENGUFpDaVYzaGZHQnJQeVRyNVZ6ZlhUMXV0M2hhNmJ3?=
 =?utf-8?B?YlFkZUc1OEhjK2Q5TnlFZCtiM1FZTWs2ZjBvakN0VTA5VzJzNEs5OUMrNEZU?=
 =?utf-8?B?NHI5Q21CWlVMUGhOdWRiaXhURmMvL2orWGFsMzdBNzFOWk1SOENrTHhzRTNi?=
 =?utf-8?B?RzYyK0FtU1FrWnllTk9hY2Zqc3kxUy9vOFpRaE1aZEYyQVdUZlBybllGazll?=
 =?utf-8?B?cTR0aDRMNEpsTGdtSk9kOEFtVVZZWjI0U3QzNjJYSDRLRGVjQ0crQ1BEc2VO?=
 =?utf-8?B?bXpteEdkRE9MaUcxbW4vS1U5TVZuUHQ1NlkyUEI5Mlk3cThsQjgrWVN4Q3JV?=
 =?utf-8?B?SmtwampTc0h5WlN1QTdsb1I0V0RoWW9SS1dDT2dwNjVsQ2ZEZ1dnK2xzNWkz?=
 =?utf-8?B?cG1Gbm1jcXAwaXEyMVMvZU9XMUwzMy84SGhwVlpyckF6RjJ0Rk1mQ25PakR1?=
 =?utf-8?B?RmY0a1RSaXdkRkticmtpQjZVbGphaDZQemF4cFpzb1RQck9lZzNKVEhsTWVQ?=
 =?utf-8?B?U1BoM0FLYVp6REJ1RjZRUWVHTkRSbXlBTzFtM0krWll5eERwNTJDVjcrb1FR?=
 =?utf-8?B?cnI1NUdjSmtBTzN6NTNIclBtRUR0elZraTZYNi9kUkRybXVaZ25YR0pKNWZz?=
 =?utf-8?B?bmxJdVlDQVk4RHpERlhWQ3VPaTlCVGZvRzV4aWhzQjhUNThBam0vaC9pbGds?=
 =?utf-8?B?Tnh0Y0ZaT3c0MzYxN0U3QlZBSnl1NEw2NjVTZzdyemhFOSt1SEtDMVZKbnlG?=
 =?utf-8?B?MDZQMWVVU3FjUktsdnBlL0FzTGtCN1lkWEtJYldhRGdHVnkvMzAzRm9EOHQ2?=
 =?utf-8?B?TXpVUGJHeUNBejdpWm10cDJqMjErWUJJclpFNXJDK2xuQTJkWHJ4RDEzM3Z3?=
 =?utf-8?B?L0p6L1R0NndEMUZzZDlvTUl0Q3k1VDRDR0FFajc2d1dYYUYyL29BMUpGRldT?=
 =?utf-8?B?NjB3K2h5aDcyc3NXbnhUZHJFZlFwR2kzMXV6R3Q3b1lsaW1nMVp2eUJBYktl?=
 =?utf-8?B?OXRDVVF3WHZmNzRueVl6dFN2SzZtaHhjMy9QaHMvV0x5a1FYR2orbkVQMmlW?=
 =?utf-8?B?N0VsWWpGVWN6VUhWTHJveUpuTWhmY2YwcElqdmE1VlRtMG55aGhNcnhtcXBt?=
 =?utf-8?B?Zm51ZURBMHNPUkxsRXhXMkRySGxZaWlBSloyS1lBRlhsMU5reGc0Z0YzTGlv?=
 =?utf-8?B?TzBJZitERnNMam0wR2RjQWVaZVZtNWt0aXBoei9uc0Y0VnhwYnZEQ0dLNzNw?=
 =?utf-8?B?V2M1SEpvUHppOGJTVDh4NzYxY2hPY0VvRHJxQWQzaXBBcVBRMmg2bCtteTd4?=
 =?utf-8?B?aFVMSW5vcGF0Ulp3dHZMaUdHeUVSNTNpb1M3NGdMSEYrSWdNNGlScU5MZjVa?=
 =?utf-8?B?UXF3ZUVhbDB5aXNIWllvRXgzOTVFWk0zWE1oKzdFek5tc2xCQUtWVEEvYytq?=
 =?utf-8?B?WnNpWkxlZUI5TGg4cFhaMFVweFh6KzZYRFNkQUF1V1hIYVE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3a63392-f575-4bcd-1771-08df5304c77b
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 19:20:10.5064
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6131

> > Hello Guenter and hwmon maintainers,
> > 
> > I hope you don’t mind me reaching out with a question regarding an existing
> > community driver.
> > 
> > I’m a Linux user interested in getting proper support for the Razer PWM PC
> > Fan Controller (USB HID, VID 1532 0f3c), an eight-channel fan controller
> > that currently lacks an upstream Linux driver.
> > 
> > Some promising community work already exists:
> > 
> >    - Original experimental driver:
> >    https://github.com/SlimRG/razer-pwm-pc-fan-hwmon
> >    - Pull request addressing USB communication and stability issues:
> >    https://github.com/SlimRG/razer-pwm-pc-fan-hwmon/pull/3
> >    - More recent fork with Bazzite/Fedora integration:
> >    https://github.com/ANeuen/razer-pwm-pc-fan-hwmon
> > 
> > The author of the last fork reports successful operation with CoolerControl
> > on Bazzite, including tests involving USB disconnection and reconnection:
> > 
> > https://github.com/openrazer/openrazer/issues/1809#issuecomment-6838865434
> > 
> > The driver exposes fan RPM readings and PWM controls through the standard
> > Linux hwmon interface. However, earlier versions experienced communication
> > and stability problems, and the current implementation still requires
> > external kernel module compilation.
> > 
> > I am not the author of the driver, and I cannot claim that the existing
> > code is ready for upstream inclusion. My intention is simply to help bring
> > these efforts to the attention of people with the appropriate kernel
> > development experience.
> > 
> > Would a USB HID driver exposing standard hwmon attributes be a suitable
> > approach for upstream support of this device?
> > 
> > If so, could you suggest the most appropriate next steps for the existing
> > contributors, particularly regarding stability testing, error recovery, PWM
> > safety and preparation for an eventual upstream submission?
> > 
> > Any technical guidance or pointers to interested developers would be
> > greatly appreciated.
> > 
> > Thank you very much for your time and for your continued work on Linux
> > hardware monitoring.

I've sent a patch here:

https://lore.kernel.org/SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com

> The main problem is that the driver is licensed under is GPL 3, which
> is incompatible with GPL2 as used in the Linux kernel. My understanding
> is that each and every contributor to the code would have to agree to
> re-license the code under a dual GPL 2/3 license or under some other
> permissive license such as MIT or BSD. Google search actually advises
> that GPL 3 licensed out-of-tree kernel modules can not even be legally
> distributed. However, I am not an attorney, so I would strongly suggest
> legal advice.

The LICENSE file in the repo is GPL3, but the driver itself is GPL2,
look at its SPDX header. In any case, the patch I sent is essentially
a complete rewrite anyway.
