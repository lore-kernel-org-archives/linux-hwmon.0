Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277552;
	b=Cl86mY0FseeSi3ngda85og1T32pOsKaMEPil+VmavvdiB2HELHro69X5NbrJxrEo6LqR
	 bmRokkEIaciVoJFfH6yVa4DMIrn+QrA8RwSsg53C/fb2uo/m1g1StUFtzpseqp/0qb7pf
	 RhB+/2PdW+R1diQjEo/PaGM5V7GjZtWDsjxDgQ8vfmkG/NJnQ2zOkW3PjyNb9DTjbU9jx
	 Eq5U9SXAMhZYmGH4WG+Y3IhOMaHOlfI9p3T3Bs4kg82cpYTIrmv0XRrKVDWXFD6OxpQ2c
	 kw8SBVH7fsOKzu6/YH4gwkJFVOWmOrNM36z272Nfm2tyMYs3JC/gDd3YsG0Y2qt7oBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277552;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oRYQiIUKYJjjh2nDJ8f4lZzFSwMhk1YE4Nk6RN3pKws=;
	b=B3SVCtg9VM6SSm0ogyJNriTKiN9d4tVRlt1hizFf3lOx6+MyCR/nmSnM9cmc9d4+Yxjh
	 5vLArnWCamRkwMFWazU1/j7BNT2dj2lxpLuZYKurj6gbtICHkuEcj2PSXzOSe44qGTZCg
	 izQYtxy1I/+SRgDFYbt/pCwxwWnb5c+xp8/fUcuGKmaOhYaqXnoGvycwh8BBfm3vuzUpS
	 RcXp/v006CUy8JPWw1q97AlKXYp6tG2bKs6fF4wz6YeEQq+OpuLL3W5VA8GCHq2c8QGIf
	 OqWwCqwgR/sU3Bn05iQ8Fnavfap0ehhAviUbwcBpqwKu7mDP0gl/UwCSTGYQmlvKxLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amperemail.onmicrosoft.com;
	spf=pass smtp.mailfrom=os.amperecomputing.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.98
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021098.outbound.protection.outlook.com [52.101.52.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89786606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 19:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amperemail.onmicrosoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=os.amperecomputing.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nyVm/1ejxX/p+rIylWJuag0Er75paOqWoO7mj5c84f3absf4qyh+PYThi9Dy/0GlsWjqp2UhiUIwKeYsoAXbazWRVNxrFEeCM4b/82K0imEjn1+ZBAZRZn2QnDcXOUDafipBlKZhGSlzINmKw8PaU7CxxEKgAfaO8U4KC6u1KYDAJk0sPCCNTW7tF6TicLa0Dhqj44D0SRMuobZaPIPFXzGclpB2M+oYxZ1DBIxwV0K7uGJHj8vBAzZF6I2NrwnjQAsQNsEtMJdzInK3wNY6z7ugVEYn0OVN54y7oGrD4Ke35+GbMxvVOr6tJa645ui9YwIKCecejoyzBnUMhDXyIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oRYQiIUKYJjjh2nDJ8f4lZzFSwMhk1YE4Nk6RN3pKws=;
 b=v7ThZjY1CzpF8JYxg9YQr/9VQ6GOoRfU5dmgPuEx2WDRUluZXzECTIBohsLA+TpFRJzdrpccZknmpgA88BQrQBFZlmESmhic89w5vNVQfJiL5h0JmVWjMY+liUuqb4hyN8YEZI3mLwtEdNlB5te0jkS7rkD47s2Ldk4p3Kq8UE02+xViNgi8BKUgvFEW6Rao1aQAeCWcUeW6tb1x0TlOuvjXqw+C7ViuY/IX12HbzZYkyVfMxDQBY9bwakuN5AulMOqcRXsw1bC5EWAJuPS8ALvzWoN8/CTnKAnDLvaNgBx7GB6YzzYl1KNcinfnCMD33nKDG52eUJk3R3tw8KNyYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=os.amperecomputing.com; dmarc=pass action=none
 header.from=amperemail.onmicrosoft.com; dkim=pass
 header.d=amperemail.onmicrosoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amperemail.onmicrosoft.com; s=selector1-amperemail-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oRYQiIUKYJjjh2nDJ8f4lZzFSwMhk1YE4Nk6RN3pKws=;
 b=WhjMG0ZQ+EFUgnnwcyCyJ9fWvUPQbJQPs2UIduiSr/dpsTwFgj1gExB8GXmZOunCVsTW4gMeyb59bVFoB+c43dVqSUv0kQQ63f8yagtzD8pklw6Ihs1IOsHHU9UyCxiPedWIc3ZjiDtKoZX5DKfna+flE0x4No8pIF695mt+HeA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperemail.onmicrosoft.com;
Received: from LY0PR01MB165754.prod.exchangelabs.com (2603:10b6:404:212::11)
 by BY1PR01MB8993.prod.exchangelabs.com (2603:10b6:a03:5b5::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Mon, 14 Dec 2026 19:45:47 +0000
Received: from LY0PR01MB165754.prod.exchangelabs.com
 ([fe80::76a1:3b69:a2fb:3b2b]) by LY0PR01MB165754.prod.exchangelabs.com
 ([fe80::76a1:3b69:a2fb:3b2b%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 19:45:46 +0000
Message-ID: <34f676d8-4730-4e4a-a85b-0da3482ee3c6@amperemail.onmicrosoft.com>
Date: Mon, 14 Dec 2026 14:45:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
To: sashiko-reviews@lists.linux.dev,
 Adam Young <admiyo@os.amperecomputing.com>
Cc: linux-hwmon@vger.kernel.org
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
 <sashiko-outbox-268978@kernel.org>
Content-Language: en-US
From: Adam Young <admiyo@amperemail.onmicrosoft.com>
In-Reply-To: <sashiko-outbox-268978@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0236.namprd03.prod.outlook.com
 (2603:10b6:408:f8::31) To LY0PR01MB165754.prod.exchangelabs.com
 (2603:10b6:404:212::11)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR01MB165754:EE_|BY1PR01MB8993:EE_
X-MS-Office365-Filtering-Correlation-Id: 9556c51c-fac3-4284-46c0-08df5a1ad908
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|22082099003|18002099003|55112099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261021121427099003|261102123227099003|261026130827099003|261021123027099003|261026121527099003|261021130227099003|261022075727099003|261021133027099003|261022115727099003|261026135527099003|261026140227099003|261022113327099003|261028144727099003|261022105027099003|261021135927099003|6133799003|5023799004|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	hqkxMpZAbGqrNZXdDX0PticZMmzA5J+fwBLlaLkman2DawSTqpVJspYfgkdH8V2893wPa4nfXkXT0swyJ0+glEkTrdcHIuI9ornhxsBPbuN44X3//AuJYBfIBPxOhHzpazIY9j9CGLb3t+/1JOFLXOsm/3AWTIkUQ/fXBN/xRUfKUWuo67WrQ/iXemhVKrR5qtRjmqzUJ3kE3K/YO/h+rOLHIm+oVkz0fYpxci1svgxptI10EPYjmWQHjYOZ17PAUONazAVXQkrQ19EpIO/w3wGi1Acw0Nxty9Jd/3K1qRdsOAud5FtvJ03SvcA5gMiLut3DU/bA9kbWQKoMUOsieyXLtYjh4Zi+9JwV5zCA9Thulv9W1MGhEnG9um7sb19FxABIXmtyDSBAzry16VGYs/ackqEI432gZ8RI5t8QLBQt4NZbaDtPquc6RFseKxxABdA68vi1W9Xy0iYpsjKDue+x4N9+zUzP/O1t5BbPVtMMaieJXe2POyuUigNhLxXUP6ogP+6gVHTzg/Omwk+6ux/gaILKXzjj/uzYbEuyT+FZELsZF7LdRjPRRXe48RW2ckC5BR+VoXoDJs2zwHshmR4EYMoIWt8bCBxjFE8CINYJEmw/+RXc9r8HU3M/GF5p
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR01MB165754.prod.exchangelabs.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(22082099003)(18002099003)(55112099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261021121427099003)(261102123227099003)(261026130827099003)(261021123027099003)(261026121527099003)(261021130227099003)(261022075727099003)(261021133027099003)(261022115727099003)(261026135527099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021135927099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?alYremFLVVVKUzIySkN0U0ZBVDJvTTVhb0lINmdBdkh2aEZZWlMwOUx6THhw?=
 =?utf-8?B?Z1JGSWt0d0tnQTI3RDNhZ1ZhdmVNRE43STZHcXpPOU5SZ1ZUWW1OTWlRYU9i?=
 =?utf-8?B?aFM0WG1wQXYyb0lCWjZNYzV5clo1MS9WL2UzRDJqMG5pVGVHSUVCcllKUVI1?=
 =?utf-8?B?NW5ISVBUQ1VialVHait3dDNySUhxb1hGeVV4V25UalVja21hMEhieHo3dVQr?=
 =?utf-8?B?NldmZVl2bE5aNTVIa0NLdlpBUW5zelg5VG16RDNhRnNudnl4aUNnTHFYdWtP?=
 =?utf-8?B?b2VxdzlzMldpU2RyNXpiOFpkUjVWUmM0dk52bTltLzhSR3RKRE9HS0VrVk9T?=
 =?utf-8?B?akFPTitXNHZJYzlQTFdtN01KTU5YQ21heWxDbmh2cUk2dkd5SCtsMnYyWU5i?=
 =?utf-8?B?bEorOVFYN1J4NEFFZFk0d3AvalVkSW9US3gyeDBrRGMwQWJXZHh1NHMzckpY?=
 =?utf-8?B?cVBqbk9iMllOOWRQc1NmVFhNcy9YZVNVTEk4VlY0QXF6WnN0NStka0Q3SkJ0?=
 =?utf-8?B?bmRrclVxMDFNUTYyd1Zxc1dkT2RkWGhycTZLRlJScTRwVkVhZURwVFlhZUdL?=
 =?utf-8?B?V1RPeHE0ckNlOTg5NXNkRDc4dzZkZ1VUTGM1Qm1MZ0VBM3lVU0lJR290cFJ5?=
 =?utf-8?B?OWhqelNzaWlUTVVkY1d4ei82emVzdEhuT2ZEdXRiUDVndGVsdlU4YnNPTGhK?=
 =?utf-8?B?QUg4S1VUMGdGNVdieTJ1MFNLUXVOYkZWUEN6eFpxY0VBMVloUnhHUXJZTitW?=
 =?utf-8?B?YzM2MDRVbnZQK2ZuK2J4dFpTV3l4YSsrcVM3VU56WEpFRVdlWHdYK2pyMFdI?=
 =?utf-8?B?R2Z1dVlCWDJJVUZsNWU2czhNTmtCQ3V3TWZlb3hJbjBJdHR6dTRVQlFRTFhm?=
 =?utf-8?B?cFpoWUZQN1F0SXAxSnZ4V1phdUlyektsYjU5eE1oKzd5Z2NhTXZkZzE1b0Rv?=
 =?utf-8?B?TklIaFNWaVlQZ3Z5aW9TeE5IZEJIVDVBZUNFQWJPSUJRTkZRU2txU0puK3Q2?=
 =?utf-8?B?a0p1enhUbG9hWDZWTWFZUHVQUmxDZklVanVUeWRnYVN1TjVZbWl3Q0FDNTFK?=
 =?utf-8?B?Z2hBZWxDRWo2OHBJREdFMDFhQ3RNdldvRlJWMmQxdVZQWDR3amhvYllhTWZH?=
 =?utf-8?B?b1B0Ri96aFN1RlYxZ09PV1J0VEp2eGJLdFdJR2NOaUdEeDB5Vm8xQzJsaG9Q?=
 =?utf-8?B?N2kyVzRQVWVoWVBBY1ZPT0M2UE5ZVU9LOFpBZmxveVE3WE91b0c4bGdOSjRm?=
 =?utf-8?B?bi8ybVQvMDRlQ1ZheVlTTnMreHNScEhLN1RqT1IyYlQ4MjlOa0E5S2ExcUNk?=
 =?utf-8?B?STh3OCtiYW9CV1RHdHpUZ1RUVWVEMlhrMkdQdGwxS1BrNHFzRTIxd1FBYjFP?=
 =?utf-8?B?LzVpdlZFYkFQZVB4QTFwRjZuN1lUL0p2OG1ONFFTWGV2ZGNlMDFxUUM3V2NQ?=
 =?utf-8?B?N3pEV1BkOU9XUHJRVnpqTE9iK3FHWUMwV0J6NjVtbVJNOTJlQjdwVUxRMUtP?=
 =?utf-8?B?RzJIcmVRTGV2TWJySk01ZnhuNmtIcFZFQXYvTGFmNHhNSnhjamNpTTlvTlBy?=
 =?utf-8?B?NDBvYkJBaG8zc1V1bUUzVlBKcmcrM1A5UWNTMGNkRlo1OE4wb1RHSWdPWXdp?=
 =?utf-8?B?STREZ2NlZXVLZitxZDBEUkxYRHRmY0FnblZLTEhkclF5MmRPQ09HT2RuMURY?=
 =?utf-8?B?NHdENEhmdGYxNDNMV0ZlLzMvbWxiYkNYZFFhcTkxOUJSV21BcGtTQlJCZlFP?=
 =?utf-8?B?SkJXTFFsRGhNdTQ1aHpsOEpwN2JsQzI3eDBnclZLMU9qM2N4NkNVRlowVjVy?=
 =?utf-8?B?b3dzdkFvZ1FyVExkVjdSdUpMU2tROWo4WkFkN0JZczdzZXZxYWtKak4vQ3lm?=
 =?utf-8?B?TWtVVXhtdWJZYlV3QXplNnpUb21PMmVwUTBsV1BtcnN3R2UrVlVhd0VBQlg1?=
 =?utf-8?B?Ly9rQU5tM2NBeHJxVTVnd3EwRm1hWDBFNmNGT1RBbzlWaml6Zm5LY1Y0VE5R?=
 =?utf-8?B?S1k0RDRlcGlXUXBDOUZsODdBUU9TeGV4VHpSQWdQSnNJWko4Zit2UmxBajB2?=
 =?utf-8?B?YW01aDBpZXBSTWNSay9UNGtyZzRITU5VUlQ5UTlBTVhIRkFyUHZLaGt2d0dG?=
 =?utf-8?B?Si9QWmhEeGUzZ3MrTkxodWxzSzkySHhBV3VZd3BPWFEwTVF5dlVrVHQ1WG5a?=
 =?utf-8?B?QTA3b3duVGJEMEQ4VGs1ZkQzOFQ5MWJPYzZ6L01BSzBJSHZmeFFKMUxZb25Y?=
 =?utf-8?B?elJrdHlobzlEU1ZWVFJXQ3lNU1g4MmNrS3Z0RCtIOXV2eUJrTExaQ2ZSTHFT?=
 =?utf-8?B?Q1NubkZtN3MzY2tuUm5RYVk2aEZiODRjd1VUaW1vb3RFdUVYYWNXdkFlVWpv?=
 =?utf-8?Q?1YBRlzuw4RKu5V0s3ggQsvwpfI2DB97ErQpCF6uVZWv2X?=
X-MS-Exchange-AntiSpam-MessageData-1:
	VziJT3Xqx0HrG4zZWXtJ/McodEbpGaLrGwS89JFFxWb7g/nl35lOv4kc
X-OriginatorOrg: amperemail.onmicrosoft.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9556c51c-fac3-4284-46c0-08df5a1ad908
X-MS-Exchange-CrossTenant-AuthSource: LY0PR01MB165754.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:45:46.7528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3bc2b170-fd94-476d-b0ce-4229bdc904a7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SYJ/+sGaJVSJtguF8q4V4zL6ZJa51+CZHhZmBh97zKYfkZeN27tMc1wYvHEfITrr3PUyNeB2LZBnvSRv+wj2R2632lFwq4+M6e/W849Pjfu2k/nKAHnzVaHvjXLVVFB+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR01MB8993


On 12/14/26 11:15, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mailbox: pcc: Type 4 error_status_register still parsed and
>    mapped at probe
> - [Low] mailbox: pcc: missing Fixes trailer for c45ded7e1135 in commit
>    message
> - [Low] mailbox: pcc: commit message ACPI spec URL links to Type 5
>    instead of Type 4
> --
>
> commit d7b217c05e3ff24bae24fdcf1065789424aa26e7
> Author: Adam Young <admiyo@os.amperecomputing.com>
>
>> mailbox/pcc.c: ignore errors on type 4 channels.
>>
>> THE ACPI spec states:
>>
>> "[The Error status register] Contains the processor relative address,
>> represented in Generic Address Structure (GAS) format, of the Error status
>> register. This field is ignored by the OSPM on slave channels"
>>
>> Referring to type 4 channels.
>>
>> https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5
> [Severity: Low]
> Does this URL point to the Type 5 subspace section
> (#hw-registers-based-communications-subspace-structure-type-5) rather
> than the Extended PCC Subspaces (Types 3 and 4) section where the quoted
> text appears?

Yes, that is the section above it.  If this gets resubmitted I will 
change it.



>> Signed-off-by: Adam Young <admiyo@os.amperecomputing.com>
> [Severity: Low]
> This looks like a bug fix for Type 4 slave channels.  Should this
> include:
>
>    Fixes: c45ded7e1135 ("mailbox: pcc: Add support for PCCT extended PCC subspaces(type 3/4)")

Would not hurt to add this.


>
>> diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
>> index bbc6f0dfd2669..3cf7a6901b923 100644
>> --- a/drivers/mailbox/pcc.c
>> +++ b/drivers/mailbox/pcc.c
>> @@ -273,6 +273,9 @@ static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
>>   	u64 val;
>>   	int ret;
>>   
>> +	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE)
>> +		return 0;
>> +
>>   	ret = pcc_chan_reg_read(&pchan->error, &val);
>>   	if (ret)
>>   		return ret;
> [Severity: High]
> Does pcc_parse_subspace_db_reg() still validate and ioremap
> pcct_ext->error_status_register for Type 4 slave channels at probe time?
>
> On firmware that leaves the ignored error_status_register GAS zeroed,
> gas->space_id is 0 (ACPI_ADR_SPACE_SYSTEM_MEMORY) and gas->bit_width is
> 0.  pcc_chan_reg_init() then returns -EFAULT, causing pcc_mbox_probe()
> to abort initialization of all PCC channels.
>
> Even with a valid address and bit width, pcc_chan_reg_init() leaves an
> unused MMIO mapping in pchan->error.vaddr.
>
> Skipping pcc_chan_reg_init(&pchan->error, ...) in
> pcc_parse_subspace_db_reg() for ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE
> avoids both issues and leaves pchan->error.gas NULL, which
> pcc_chan_reg_read() already handles by returning 0.

This sounds like a hallucination:  has not showed up in my code reviews.

pcc_parse_subspace_db_reg()  Does not pcc_mbox_error_check_and_clear.  THat is only ever called from  pcc_mbox_irq  which is triggered by the interrupt.  I think, if the above error is an issue, it has nothing to do with this patch.





