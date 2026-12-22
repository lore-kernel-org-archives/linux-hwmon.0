Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957215;
	b=nKi+ZKqS5VGOxEUMdm1hWnkMMgXNDi8295ep+0mgvpOPrPYP5GH/PBRST0c+7y6VDGyW
	 8bT1d+RKmuogPxm0b+daL6RQDv1B+6kDHl91EE+uhVt7JIxhWWZC2WWb+JsUIAr5xhD+P
	 sMXdgYSj7ltAejas8Fhdt+2E3Gr4hNogEgLdTEhLNQmFoEQ/DbkzVFVsapkjRXLgGcXsM
	 FnEM1wJd+O9rHQDSaGThPtTVz8HAjEq+FscGO6V8tT/cTPddGokzMev+cuPaK7uCRtH89
	 8vDHKJ7uhc3quERA93OpNNaiHuvNfIT4nQPHzZcHpHz11yR2j8dotZ3/PfvvAn/egFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957215;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GBPIw60RsdRFinTihKhcu2MXqyp75dYN3CJgOfYORIg=;
	b=hSwY01iR7+j1+FKnzZ3zqblJbPZOjXrXClrYCvvP53BJps7Brcm3+P3vPgDSuPSS0LZT
	 TAmQfhiT3S9/1HRIkyt8bzPdq4qM6fyuu2gPZgDVr7koTRukdcmObfSLxlarAQvauSFDo
	 mlo0EUTSspie14ILRN5VZXZ5prkcg+6o/LkzWXTzvXEaDnzZ6HsvCy5GLCh/DJ8uJUzqV
	 /pBDGLJ0naQd54zNzmWHvoc7SAYLqoIVFmco+DRhXTBorH4VtAeadwCmpOD1xx9DQZEfm
	 ap9rpEW6eMp5K1alk+xnLg8KM2SgzxlrV0RXwVCbavxV+phhmXpo+F+UptGwyPGwq7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cWOG0LcI;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mwRJlVy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06840606A31A
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 16:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06840606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cWOG0LcI;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mwRJlVy6
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMXi2588234;
	Tue, 22 Dec 2026 11:33:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=GBPIw60RsdRFinTihKhcu2MXqyp75dYN3CJgOfYORIg=; b=cWOG0Lc
	IAUEzytEIyuVN+cOKlnI1i3Vkz0QG53YQZv3mjXFQfXDbxDhf4gPHexoPIohsyO1
	yW3DK6H7MNDtnK1tcaR3TlZDbn1ezVIlK18p3gwA1dii3chKJ/dTR9pXWK2yXvJi
	/1qZLLbttlivwck6Anj66oUZVD7KUIio+kx8YVHmTXcR++MjG/bBjT0RCKNtu5t+
	ehiq/93yturqNQSoJgLZ3NWA/sfCey3lfnS5AnMRV3fij++qaai6g9fcnOP1DsTg
	OpdxrTkSWo43qNCdDKeUueuFcEyzakNY9aVcdd+zoJeqvGPvQZnYrkA+mV9Ui1QL
	lpnVvWponlncf5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=GBPIw
	60RsdRFinTihKhcu2MXqyp75dYN3CJgOfYORIg=; b=mwRJlVy6ssLYFQMXCVCYc
	9OW4zel9mQk27E/c1c4Wq7APldRbI6bCpscgMN9RicoQxkvk5ZJbQ54aV6EBLGK/
	UiAGq9GH38DlfPY1mhJxKiV4F8j+TvqT4DppfV/oahpaiEWtROwjEuqkLvSRchS4
	JRy3FstHt7UJ3+S+djQo+UegwAw2qcNnaWXr87M+b3h7SekwnIJzy6T2bB4NaxHt
	eV361jM9/UHXoqeGRAZT9u3d0CFxQzNI6yYg9MRQ/9APbQwI/kqXJZh4/4/a47AU
	Z4oToxjtFryLTK9XyHHWa0Dn1ZRXNKnAM1shJbiBuZzHurOpI5mtj6Ku6kQs4xFi
	w==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010000.outbound.protection.outlook.com [52.101.201.0])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmg89yv4-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 11:33:17 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BWwWWfhUzeE8T4udu8p6SP+gXOCR3++7XBwM/kuggDDUgYcqjd8DMwztI9jIrnmvYqHQZGyflRTL7FEJgADXSPt8QGUuY9YIfmnCEjvIYGJ7uZ+c1K/yHl8A7Kq54QkbkBRkfsFXb2P1VLU7Z6rGjg4L36v85DCELBp9cJ5J4oVKKLxJ0u5eAmbOaIb/MaObhpzQev1NHTcgrkbynZqpO76UNxVp4CYCp7dletetnEuqtbh0sM8dZEPc7xjRgx65Tcruq3G3F/51G7Uo9QxYSA83HKfM5m5JQsCAn+oF9MpYqL0fn73y24+hmY5uFPMFcV6sjeZPDYj6GzmcxNyf/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GBPIw60RsdRFinTihKhcu2MXqyp75dYN3CJgOfYORIg=;
 b=vJqEKk6Fy4oNEPYHkxqtzgXH4YA5/nAFU4XnBunN/uv0a/ECcVU5KNZRVrhsPpcFZRX7GKUZyOzQezrj3kgQ2SZuT2+Jw28Trp8uzxCpPtRZZ4fPZYTBqcfeBNozhg2/OzhUXx0XJV6adfsxbuQ3rfv9jhR8P0gTj5WRE/cugx7aW+Kx4Xo9fBFUytEQF0FSxmJmmgeXSR9VNm1GvEAgQT2jXQeSJ+YJQ0HcCZZAc/0GPcyAF8JIrjTiLPW1lkpX/J3aWMbinEywddF6EHNUYgud5Oavg/m7a5QYGvAdU6vBol+xt3Od6DKOLMYAUy91pXOEyRIIQaDWVFFYDmY0Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BY1PR03MB7875.namprd03.prod.outlook.com (2603:10b6:a03:5b1::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:33:14 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 16:33:14 +0000
Date: Tue, 22 Dec 2026 16:32:57 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 05/20] hwmon: (axi-fan-control) Simplify device matching
Message-ID: <20261222163257.ba1cd2b2127a2cb5@analog.com>
In-Reply-To: <e19d40117176868613dc3689a018286cbf8904da.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <e19d40117176868613dc3689a018286cbf8904da.1797606280.git.u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1PEPF0000EF83.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::73b) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|BY1PR03MB7875:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ddb07e9-d375-48a7-d767-08df60494653
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|10070799003|1800799024|56012099006|11063799006|261009223027099003|4143699003|18002099003|22082099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 aSIowJ4AX2hv3wM5erIP8BY4fMPn2t4jP+OWrcpTPKMB12+VM6gVbRtgzxMOJEKNCPqxiVCNprlJfQWMHx1pvPUY5RW/BjBRDDAfrW3DL63+D1tkHH3bzzEy4GuPEuPyGlLk8+gOiZEB1tgxUsqZ/ZXjPaz/gyS/bWexPA2wWYdY1tBTrFKc/XYIMyuRb1ic5CjYmrmU4pMfnxloEcrOS8hOUssOtDnsS/UBTERjaMMYiOcvVDmE/f7omzbzcg1/mKInTZQKS9caGjmdp1V/cP5yL7pgppk3mbQt7vPEa2W4tlPkJLB5nvAzM+qQFRj7s9tA091rraETZYr4NZdiG2wpk89T38AxcFJacaUCRbTlUoo4TVmGyoCt/m7YWa+L0CnOyVl2iY3zxgouFAT5nkGiokRNMz3PmZVzlciNDU6r85kvScSYkfGTOoXVnm2UpOlZZf3T1pG2wI4+E/aid9mjrfLK2tkLk/rv8i4TTJVN0NJae15qyhj5idz9DqqxXj6913ZOcQf2gG2nqyJFx8K8hUPZ3dLFlF94oAGxNXx8SrGdr0TX8aUjbP/TZ7J2K8m67xIbuuWxiK7rLBFzwxuGXpmGeACv2TxcnecnoaBm4vPS1nFlOAvpzbUUAdqGyw5VD4WZDVQJhLWsN/tR7w==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(56012099006)(11063799006)(261009223027099003)(4143699003)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZUFGMFRQSHVPUEQwUmFKL2FUSHJjbFA0VUJhYlB5TXFFNVFtL2NZUkNray8v?=
 =?utf-8?B?VnNKS2FPZUNPV2ZGQXhHWG5pRm1qZVpKUW12MWl2UnFOdUtrR1o3T09pMUdP?=
 =?utf-8?B?cUVZc2ZIYTZsTTJVWk5ja1l0TTVTYVJnek1wdFJQS2VhVW0wTmxVdjgxQ0wx?=
 =?utf-8?B?ZzRSTUdORjBCck9HZEZURVMrVHU5SEFOVGMzb3hEVFlWRWJneklPemxTejRZ?=
 =?utf-8?B?d2pTRWhVUGRNdmFTOGhHNzFOclozSEtDVEgvQzNPNXdtaGNBSUlCNzkwRjl1?=
 =?utf-8?B?OTRQWW9HS2dRc2hKNmZaWGJwamhjN3NGclJRdEh5dXlFb0p5ZFBWcmJwdnkv?=
 =?utf-8?B?aWlpN1kxVk9WNEFWMi91MjJLamdPd3MvSGFvWGJLR0RTeEZ3V3Q1TEc3UGkz?=
 =?utf-8?B?UlYrL1NSZVFJbzhwN3MybllUbm5nenQ2QWFiWmVVNTlqN2psb0E4UVBEQ1ho?=
 =?utf-8?B?ODBONno5SWxmMzNXTG5LQ3h1Tmx3QkQrRnRTQ1kzeUhGSDdPa01hTDI3bW1s?=
 =?utf-8?B?UDNrQ1VJSFpzdmcyNlVQWXpRcFFWbUdZR3QxYmxJNEoxTm9ONEVETThndlVP?=
 =?utf-8?B?VFRGNjk1djg4enZvS0YrLzJQNWJPbE1ja3JaY1JCTEpqdCtWZWtBdklqSXlJ?=
 =?utf-8?B?QlZmSmlZNWhYbjhEWDFzYWZDNHlVUTM4cnRUdHVFaEtjdktkWGUwMHIxY0Zv?=
 =?utf-8?B?SnFINllEVWVmK0hJdU9IQXJtcHlZL09OZlJ1OXR2d2hRMTdDSUE5NmtET2lL?=
 =?utf-8?B?UnNJRVlUdGpKSXJVMG1UMWlIN1hKMERtaUZjWVNsWDh3QVlQR0xiOVB2ZjU4?=
 =?utf-8?B?ZEdWVFFOMC9vMFdJMVFrMW14eHpEOVMyb1RBOGlXVFNaRURVVW9OVXdNT3dM?=
 =?utf-8?B?aVMwODBNZHZpL1JEYi92T1ZLRHdVWTN0WkVJV3ArSkJMR3lUYkgwWmJQNWs0?=
 =?utf-8?B?WTZvTDA4V1VVK2pmYm8zdGNPMlEzNUZmcnhzM05BM1FJd0RaQlNxeUFKV0ZO?=
 =?utf-8?B?RnRKMzJTR2dCS0YzZ2x0Rzc1UytxODBLSmFFU2dUdWxuZExvNTlnakdwMEhv?=
 =?utf-8?B?VURQaG9MM0RidEM4UEhydUxGZTNGV1RnK2R1aDFwbloxVFJ4T2F4WS9rWjF0?=
 =?utf-8?B?S1czc3lFQlE5dVU0dVVvS0Q5Y3NPOUhBbjUzZE00WWFGbXBRL1FQTEZIMm9m?=
 =?utf-8?B?eGRiakhOc2phTEkvZDArbVNrWE1ROHhQMlV6Q1d5d0VTdzM0bWNadnBEc0sy?=
 =?utf-8?B?Vm1YTExCUHhKUElqcUdjWE1wN0tZYnhEMTJqNVZmMjFVQVA1SDF5UG1LQmpo?=
 =?utf-8?B?OFpmTkc0enZQOWxIeVFLcHNlK2NwQ0c2TnVkdlBPaXZIYXVPcGYreENYTVZM?=
 =?utf-8?B?OGZmTWFJYnlNcnBUbGtic2RDeUgybVhubHZNWGhNZS9RK2krNWYzanU2SUtP?=
 =?utf-8?B?cEZvZFFmdmNDM0lNUHZGcElnNElTYVR0VG5PU09PRUxZTW9FeEozWjZDSlFM?=
 =?utf-8?B?NEYwUEpMMnFqRWlOcHE3SFVvdXpmbkNyYWRpQjJ3dnNQSE44V25QK0l3OUF2?=
 =?utf-8?B?VVFXNXIyQW54Z2xVR1NaMXdEQzRPSVorOEhnV3ZvdDVIaytPeStEb1llS3ZU?=
 =?utf-8?B?RmNjNnduaXp1aUZCK0RDT3RVQm1Yc2h6enBEd0o2dEpObk50bEJTSWJ3Mm9B?=
 =?utf-8?B?Z1grQWhWa2lUdXp3T1MzS0U0T3RkaUFFOTdIbEFLTkI3NUJaL1pFMndsWjZp?=
 =?utf-8?B?NmE5TXZ3cEpOMjl1bmN4TVJIVStCck54dUEwZWp0NFRqb0xZVlhzOGpmMnow?=
 =?utf-8?B?c0NKS2pXUGJ0TDdMYXEwRldmTWZjOG4vdW4rS1lPUFNPcmVoMHVVZ2g5ZGQy?=
 =?utf-8?B?Vm9kakRRaU5LMkpyTE9YY0xERG9yL2FkS0IrSnh5SG84TEh6UjNkai9MK1BQ?=
 =?utf-8?B?ZUlpTlhrQ2hMNjRIbElVK3pQTzhqRlBpaGdVdnJDK0hIa0NUUFAxRTlXVS9T?=
 =?utf-8?B?UG5GSFdaODVkM1pjNnh5VnZMN0NvRkpMWWNGUnNjbGJnZUdHZ1pBQ0FBWm00?=
 =?utf-8?B?UmR4Y0hMZkpEVXV5WFVjeWczMnVMV3JHbHhxUzlvellKa0ZoRjNmSXY2aWJl?=
 =?utf-8?B?b21OV0cwUVh1UGdRTUZ0Uy81OTc2bDN2cUZtR3hTVC8rYkQxaGw1cHNaKzVx?=
 =?utf-8?B?VWpoZ3E4YS9MNDRXK1FtRDRFb096RnJCZXlXWjdwVVpKV3EvU05GZDI4d3By?=
 =?utf-8?B?SWpVK1IxVC9CV1lkd1BCa2ozbi94d3R1dENtVitSUW5YTlljZzRtQjh3Y3hl?=
 =?utf-8?B?a2o4MUk1ZXM1NFBZTUtLQXJ4SnJXbjY1N0hNM0NmeUtkaDkxTXFWYVFNZ3ZJ?=
 =?utf-8?Q?MsZGPnutJRrFKrLI8RF4HZ1DVnZF81h4zhrIMH2R/mxC9?=
X-MS-Exchange-AntiSpam-MessageData-1: p0UQN6w69W3iMw==
X-Exchange-RoutingPolicyChecked:
	aPcoAbofvTJ8v438CgvQXNbzl8YhrnXk91W0JXrPlvl35OU3NDUItoOi0QLse7aeFtdEZ6OQLhB5wLpuSH1fdLKGmHFHna4XLmmbPRL99qGqSBC+VSRCbk0P2ZywvSM8rIsyXYPPfnx0HfXLSNhQ5Pfx369unfsEuRnMOqqASOx2WXAco2JvvwFkahFuDck3vd7Z3IagMqXz/HS3qwyOAjT2wY8UbImvfQlwO0SkXPYrs2LYpKC0hqYiMJ73Ecie1rVtyFFs2v0Z4Eb4IdYk0boKWPsj8qUbh8OT6Hzxg9fbs/ai3ZhLahGHl31c9niH7OGiKV7WQdzr69Iv5rD8vw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ddb07e9-d375-48a7-d767-08df60494653
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:33:13.9963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MD/dMCI55KOV4J5x71K0dJR4biyyMiOVnnZOibOsL+jyAdh328JJRuODTnTuqfc3EQgKfiDVRRAhZt4urrpGrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR03MB7875
X-Proofpoint-ORIG-GUID: tyAK6ZNYz7u45qLUtZyIqNU3R2x5KfTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfXwR1wKyfpQOrw
 DrflPWk7cMwcos/brZkGE5CEPTSbx85l2X0LrUQm0XGdC5Qwqy0oX6nh3HK+b1w6D2s9kFfGBEN
 GHeX35Nvs8DWOb3zBa80LVHtrP3EEtq3ud5IKa6PxwAu2ueeCDxg
X-Authority-Analysis: v=2.4 cv=ao0nmiZV c=1 sm=1 tr=0 ts=6b2aa64d cx=c_pps
 a=0bDVNUKav+K/acou55tioQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=IpJZQVW2AAAA:8 a=gAnH3GRIAAAA:8 a=vHtcYfxnaBsHke27H84A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: tyAK6ZNYz7u45qLUtZyIqNU3R2x5KfTn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfX4gRYYoXYRKTU
 ZQqtOwUT1Hc6mnRl+MP5wnGnIi/MlDA46TfdDYUISEjJ23tnxFOweTAJora19CQjwsfJ6EmmCnj
 7moC6DBagOMqgzKPshmu2fIp2oDxXIb68ozbnVX0oX9vYPfUkQS2jVs1ZI+IiBoi5ICBPWPjsHR
 iS4pMTCowK+EMnU75713flvkiDjsTyCC4roaJs3UmSqF4HQ2l3XekIb72lEC9Bj2ZvQEfY6L7ht
 WrsaKLt2gr6cBTOghGDy/HQjTUosmjii/+KTF/P7yB8B+q/j6n4ZW6lUj4Llj7kebqi5EYV6CRz
 yuDqgV7WGlWyApxOe5OAxFqB3ApwF5k3r6ao6LMOp47o37WPaIXSH9wWP2UEAoNQf506yAdpJRw
 0Lq/4FZPaPq1qQHuJi4OfLN7r3nM9kPBWj5gjMZ4yE7uCXeYfcrOIWUCSeT+CiPrvZknKSt0EBI
 e6M1S/X+P+hz5ONvOLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220049

On Fri, 18 Dec 2026 16:28:01 +0100, Uwe Kleine-König wrote:
> There is only a single supported device version. Hardcoding that instead
> of using multi-device support via struct of_device_id::data slightly
> simplifies the driver and reduces binary size.
>
> bloat-o-meter reports for an arm64 allmodconfig build:
>
> 	add/remove: 0/1 grow/shrink: 0/1 up/down: 0/-64 (-64)
> 	Function                                     old     new   delta
> 	version_1_0_0                                  4       -      -4
> 	axi_fan_control_probe                       1444    1384     -60
> 	Total: Before=8643, After=8579, chg -0.74%
>
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/hwmon/axi-fan-control.c | 22 ++++++++--------------
>  1 file changed, 8 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/hwmon/axi-fan-control.c b/drivers/hwmon/axi-fan-control.c
> index b3718a217484..85c9f84bfee9 100644
> --- a/drivers/hwmon/axi-fan-control.c
> +++ b/drivers/hwmon/axi-fan-control.c
> @@ -443,19 +443,16 @@ static struct attribute *axi_fan_control_attrs[] = {
>  };
>  ATTRIBUTE_GROUPS(axi_fan_control);
>  
> +static const u32 version_1_0_0 = ADI_AXI_PCORE_VER(1, 0, 'a');
> +
>  static int axi_fan_control_probe(struct platform_device *pdev)
>  {
>  	struct axi_fan_control_data *ctl;
>  	struct clk *clk;
> -	const unsigned int *id;
>  	const char *name = "axi_fan_control";
>  	u32 version;
>  	int ret;
>  
> -	id = device_get_match_data(&pdev->dev);
> -	if (!id)
> -		return -EINVAL;
> -
>  	ctl = devm_kzalloc_obj(&pdev->dev, *ctl);
>  	if (!ctl)
>  		return -ENOMEM;
> @@ -475,12 +472,12 @@ static int axi_fan_control_probe(struct platform_device *pdev)
>  
>  	version = axi_ioread(ADI_AXI_REG_VERSION, ctl);
>  	if (ADI_AXI_PCORE_VER_MAJOR(version) !=
> -	    ADI_AXI_PCORE_VER_MAJOR((*id)))
> +	    ADI_AXI_PCORE_VER_MAJOR(version_1_0_0))
>  		return dev_err_probe(&pdev->dev, -ENODEV,
>  				     "Major version mismatch. Expected %d.%.2d.%c, Reported %d.%.2d.%c\n",
> -				     ADI_AXI_PCORE_VER_MAJOR(*id),
> -				     ADI_AXI_PCORE_VER_MINOR(*id),
> -				     ADI_AXI_PCORE_VER_PATCH(*id),
> +				     ADI_AXI_PCORE_VER_MAJOR(version_1_0_0),
> +				     ADI_AXI_PCORE_VER_MINOR(version_1_0_0),
> +				     ADI_AXI_PCORE_VER_PATCH(version_1_0_0),
>  				     ADI_AXI_PCORE_VER_MAJOR(version),
>  				     ADI_AXI_PCORE_VER_MINOR(version),
>  				     ADI_AXI_PCORE_VER_PATCH(version));
> @@ -513,12 +510,9 @@ static int axi_fan_control_probe(struct platform_device *pdev)
>  	return 0;
>  }
>  
> -static const u32 version_1_0_0 = ADI_AXI_PCORE_VER(1, 0, 'a');
> -
>  static const struct of_device_id axi_fan_control_of_match[] = {
> -	{ .compatible = "adi,axi-fan-control-1.00.a",
> -		.data = (void *)&version_1_0_0},
> -	{},
> +	{ .compatible = "adi,axi-fan-control-1.00.a" },
> +	{ }
>  };
>  MODULE_DEVICE_TABLE(of, axi_fan_control_of_match);
>  
> -- 
> 2.53.0

