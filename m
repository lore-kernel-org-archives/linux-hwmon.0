Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850231;
	b=MkuL/hdCnPPJ7QS3fZ+5/9pIr6Db3dNvmFexNFmX5bP+NTtRvwb2KVN5y0+pP6PW4Jqh
	 6eVqCv+eltnxqKwxlL6bJoeipFnk/hA9ovBB7/0icZ5mItX25fNRvPx//sQy/W1oP+kWb
	 6FGeMTZhR/Kg09Y0vXHli9aGNZzCqckdP4+9TbQ5M068Mg0f8oZLiYpxJYI4f+N7q2qjj
	 KJeP2GKxCsI+43JMmVwdD4bgnqwybIqXO+LIrGwcCGYCjj5VsyWOOp9sUl567xQM3c3ZE
	 KAeO7007uy/05I5x5nIRKK5mw57CYet0qyBxLps/BtY5oNQPQ4jtMFqsPqMbpzg/KZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850231;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=V3tmLLAXGEpwkRiE9sE2G9GcQxjScGiVKePhvg1RVyc=;
	b=h0aDJJSeweVeDhqj7YvEgB8o7zNn4Bi39L5Atx7NZmSsB1mMKF8vr+Mwk1sEIKH8e3z5
	 wHlab/vqEViHsNC6ty9nLs2TQUppS8GFAvnElF4oYUjxAOVbNqTdfcLsnoPvOG7V7UNlN
	 SuOrkLC7w7VcGITPDZFePnUphhx0BhQ66tWfg4UUOxsnh2oKD+LYB0iCtZTTKhqhEPxFV
	 qujwQiEPUYd58wn1ncRkccRjwI65DoYFulUu3O8mrQtca5WUnNuiv/Y2UKPbq07k/A5L8
	 JaNKYxSWvy/Ccepg6pPSWWMtWat0MzYZseVLwe6Es0GWYOr0HKxj2RC9V2TVQV3iEuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qnPFo+PC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010038.outbound.protection.outlook.com [52.101.85.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA50D606A31A;
	Mon, 21 Dec 2026 10:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA50D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qnPFo+PC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B/vSigVZ3jVAjdRc4vH1qCmU+f43QybNbDgdXdbfzn0++U8bVroOruUNh/rKS9x1QjALILA2XQr1morZsc0S7TsRR0xaQX2c2gvweEzVz+nNMlk6sgQSk0098HYmd4kQuPyQqTWa0OZhKKXbVPa3Dr0+LHtpR9jwE13LLKvXCUAEsVY5apLnUet2rAlBHCeoPGLbafmCUOmiX0cEjalMWxKNkpp6BnoPG3gpgvOgjhoNu5BqKKv7jlPz/o2d9nvEZOFXLH+ojvsdXJIn0oxLK92z0WhjFnojSZvjnHQtzsTcsuSa2tEEQN2FdOSE4dl5FV+J7iN1O9I7pdLucxfx3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V3tmLLAXGEpwkRiE9sE2G9GcQxjScGiVKePhvg1RVyc=;
 b=jNum0mVYX/uT2OFyLeQ0YW/KAFNxmx/1Yg4C/HCJyGGxG4LJwQnsuoq2U3PTMATFSF4C7BFFDwpWcWuPs6m04nR0GO9+2frodypWXtNjTjpk+v1pXXq0ftYSAJHG5R/cJDU2DjI2DhNVSuKUSVl4biJZCt7cZ6/owCqHdTpe7mTGGSG8dnjWcVbmrs7VwwvKKgo+pKlmZUVd4DwtsrKb1xxd9rW/2a0RrGYi4ofI6YyKKSOhqD5RtW7qAKy39I5ltnmv0sA4+MCdOZFRcMYEJ9ML07DnV4Q76cSeyMX2aToMQ4hXIZZu/KJ4xI3SkvSvEukV90bHlnSL7/vW9ZwG6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V3tmLLAXGEpwkRiE9sE2G9GcQxjScGiVKePhvg1RVyc=;
 b=qnPFo+PC7XPk655pcTskCiajGG2QdNZeB3zk+0jt8XGDc4NjPjMR8xxP9JIuvqpL6nmMTz3Ems4KI/O6KmsFbNjhg3eMItFu8ThDpHlU1CbHLqNxU0qBSTpcW2YTSAmro3dztnII2GabO2/KI15R3RIIN3ODW8QEq3Mn5SIUb9w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV0PR12MB259608.namprd12.prod.outlook.com
 (2603:10b6:408:3ef::11) by CY8PR12MB8266.namprd12.prod.outlook.com
 (2603:10b6:930:79::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:50:28 +0000
Received: from LV0PR12MB259608.namprd12.prod.outlook.com
 ([fe80::d791:2bb7:b2ca:7b9f]) by LV0PR12MB259608.namprd12.prod.outlook.com
 ([fe80::d791:2bb7:b2ca:7b9f%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:50:27 +0000
Message-ID: <88290115-02ef-4c13-891f-3e096d19e038@amd.com>
Date: Mon, 21 Dec 2026 16:20:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/4] dt-bindings: hwmon: add DIMM thermal sensor
 properties
To: Rob Herring <robh@kernel.org>, Akshay Gupta <Akshay.Gupta@amd.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux@roeck-us.net,
 krzk+dt@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, arnd@arndb.de,
 gregkh@linuxfoundation.org, naveenkrishna.chatradhi@amd.com,
 Anand.Umarji@amd.com
References: <20261116120228.865196-1-Akshay.Gupta@amd.com>
 <20261116120228.865196-3-Akshay.Gupta@amd.com>
 <20261201024149.GA3978064-robh@kernel.org>
Content-Language: en-US
From: "L k, Prathima" <prathima.Lk@amd.com>
In-Reply-To: <20261201024149.GA3978064-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0093.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d4::19) To LV0PR12MB259608.namprd12.prod.outlook.com
 (2603:10b6:408:3ef::11)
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
X-MS-TrafficTypeDiagnostic: LV0PR12MB259608:EE_|CY8PR12MB8266:EE_
X-MS-Office365-Filtering-Correlation-Id: 5672e191-9acc-4c50-a8cf-08df5f503999
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10067099003|261009223027099003|18002099003|22082099003|3023799007|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|11063799006|4143699003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	jzfHzyKrY/G2xuvGxXUyQIYdAxp3JcUCN6j+AOTYRoWhQ+s00iNZt5t/rEezVn93UMP/3OkGnVwBGPebG/mub7rVRWyVNRo15GPsfYTkYQZNtjgE5LoB5HOcjWcvTGCvroSLTd5kJg2HNukIaRb6xfFyDN9pkvgs6AkON2MmnXQnYVDyFyxSEPpeOVCvNAcVvFnKYbV3E6ZXUz3zHsDlL5ETcamr8OFK2Lo62w0s9abPcicoiIJP73emGvfcHOlKFJRbtbZJ1EbUvUytm2xcK0HnPuYgHEv8Vf363pcTM0iEK6Gf4xj93x66DzpycZ9j73E6GoK5FB7B2Q3VMxYZpz2yQGYGQNBeBW3AKL3I+y3y0DIC7HgfmDq87qMvHksBU1WSPVFubQnm24o0kZLhpEEzDeM0iGWDCG3efDNAOvXaS45m/ta81008t/1ShJUopQKaNOsGxldXs+pzd/SxQMXjhADLB64bB6+7YtQdS4Tq600Hs/QgxlXHd/G/cY5r5GwESku1Rnn57haViJSNk9Us/2RBcwzd6HfU961GGaqkneekRI39YKGIEtpAjiqGhMjt6FSb3QWC8SAXwCafTf1Hjw1S+ifAf9j2yFnFjKk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV0PR12MB259608.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10067099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MFRjVjhxMXhnVzZRV2x3dm1qRHUwdnpnTlVyVi9XSXRiLzJjd3BqYzBQaS8x?=
 =?utf-8?B?OXdNSkVJbzdxeVBRWTNKVU5vVmlYRklhOWh5ZkxMR0lEdEIyblJRZXJTWGN3?=
 =?utf-8?B?Y3ZtQ2pFRnZJZHFsOUYzb1NUYVBGd1VsZ3FGdXdDcm5PYWhWZkJ1ZXBjNDM5?=
 =?utf-8?B?Sk9OOTBxb1kzMmxDa3ZRRmpKWGszamc5dy9CWE1EbXFpWlRpZldjdjZ4R0ds?=
 =?utf-8?B?SGs2UHFjY3VOSkhhR2JnVGNpb2xMNm9aRUFKSzRzU1d1Zm5YVFRvWXd5MGJ5?=
 =?utf-8?B?UkRDMldWUUY4UGNpQjJQcksxYW9zUWlLS1RlSTdRaE1IMGt6NThsSDhVZlhy?=
 =?utf-8?B?MXk4dkpQM1poM1JQWWFEVDRQQVJIbXZvZzVSZ1hhRmpsOEJUbGJGYi9lUmR4?=
 =?utf-8?B?eERwWGovUmdVVnQ2ekNrd0laRWJlQ1VLZkxzWXhOUzlTdkpHMFR0cEZlZ3Uv?=
 =?utf-8?B?dW1SSWxwcWVZdUxPVVdENmgxZXhPdHlqZ1pCaFRPenA5K0FLVHVEWmlQSEEy?=
 =?utf-8?B?dmJremd3TkxNdHY3eVVFemhBNzlhVU1zODJBR3ZYbHZySmRvam9oUHFyWHlG?=
 =?utf-8?B?V0YrakU3U2MveXZmbVJlNW1uZ3M2eEQyZUd0Zm1Ea3FJdEU0VnYrSHNZd1dt?=
 =?utf-8?B?VTNSWklUbEF6NldjSzNMTEI3anJEZUVUN0VOMUIzdzByUncyYWdlbmRMWUtE?=
 =?utf-8?B?OVRvMXc2elpLV3FNQW14Tk84Nll3Kzhxd0JCZjAybkt0NTZ5ZW9IWlVDMWxj?=
 =?utf-8?B?d29XZHdYSzdpWHd3RjBMa21QTU9haTdwWGF6QTRpM2ozVVZMOTFrRWtpVXhS?=
 =?utf-8?B?dFZ2bk9yR0NKa0xZVGdlb2tjZFpOb3BHOVFYNERmbHhYTzFTWTMwQzNWRlZr?=
 =?utf-8?B?RTNodmY0R0tIcWZkY3B3QlFVTCsyQmRXMjBmRURKTG5jWFIveFdtUXVZQXFL?=
 =?utf-8?B?RUNQUlAvRmlXZUNKUEY2dmo4aFgvbyszTkNvKzRRS3VlbVlFc3hUM1lGdTQ3?=
 =?utf-8?B?VTZwSHJ1OWtESkE0MmtWWlNyZE5SQUJXRThVbDhOOGlERzd6b2tJZ29kOXdh?=
 =?utf-8?B?b3FBVzR6ckwxbk10UzFpTnBvM0UrYjNHQmVMRjlLRnd1RFVPYWVtVnNHbkE5?=
 =?utf-8?B?Y2F0UFR3OVVnbENKcTZhMnRXZDRXbDM0S3p3eEZxMFNTcWNpL1drYzJvYVEw?=
 =?utf-8?B?OUJZcFZJTVVtL0lmWk01VlVickQ3OFpaZEppU2ZsaHBhMDFnTkxzbGV2YjdE?=
 =?utf-8?B?M2o1VlB1anNpS2VyaVZWeXNLMys3dnlpMWtwZXdBVW1IYTZmekxBNkRMak1M?=
 =?utf-8?B?cUQ2cjBHRVlzL25nS0EvU25hU3E4Qks3YWtQa2lyUDdRWEVDVFoydGEybnMy?=
 =?utf-8?B?MlB4MEZEam1GdlMvMG1yTjFpOXhlVjBYSHpUTEJ0VjVTbjRVNVd2RUdHQVpt?=
 =?utf-8?B?eXBwWVQrajFVc3pIYlB0Y2tpa1lPY29jcHBxc0pLQlRncHJIQjhORE5qUnNa?=
 =?utf-8?B?ZXJuY0QyeHhpK3pwWUdmNDNEL09SRXFYMlR1K09xRGdHWU5UdHRrbGY2OHpm?=
 =?utf-8?B?WkJCcldiUEVGd0hKRllMMklaTHR6QWxaUTZGMXRpdkVxcjg5SmpJQW1qRXIr?=
 =?utf-8?B?US9NalpKOFVhdkM0S1ZsZ054UHhnTFZGaGRpbXhQTElkTittRzYrVWJ3bUxF?=
 =?utf-8?B?NWJIUm5jbElVbThRRFk2alc3aDhjWWh4UkhEbFR1b1FIUXpOVkRrcktPeVRQ?=
 =?utf-8?B?YnczQytKOU5HWngvcFV5TWFPT3drb0RvQ1FVTVN5L0FyakpuVEJWTTR3RWVS?=
 =?utf-8?B?ZGtjMExTWkxhUTg2QitNcnkwNFh3cnhwWkhvekR0bjYzMm1tVEZwWXp4Zmhk?=
 =?utf-8?B?ZzhxdE1vMDBOM05kYVRwbDVhVVdlNnFCbWV3WTFTckR5WXh3NkJqQ2hiV2pG?=
 =?utf-8?B?MHdtQ25jWUQ1TUdXVTU5dGF5U0JvbmU0TlppSDBNOWxQZisrekFlQkpETlB1?=
 =?utf-8?B?QW41THp5UUlvelZtQzByMlRrSkFVK1JybWtEd3YyNFE3eVp6MEoxY0c4TE1N?=
 =?utf-8?B?eGZhRGNQSXRQWTVuTGJWUFZiRTdkR041VUZhZzFxOGpQanFnTGM2cGpZRVhL?=
 =?utf-8?B?Uk4yQUptei8yU2UreHBjUlB3SXhDQVdUdXVBMkNWK2U4MjZaeXNlK3RFZDN4?=
 =?utf-8?B?a0g4SzQ3TmxPeEZyQzRSWGozWWt6UFN0Z3Qzd2VoSFoxNHh2VVMvUUJKZk9U?=
 =?utf-8?B?WkFSOXlzNXZJYldseUVPTUFBbzlHZGhBaVozMUxoaXllOVFDb1BoZGxiV2hE?=
 =?utf-8?Q?oSKa6OumQm7iiJ4+10?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5672e191-9acc-4c50-a8cf-08df5f503999
X-MS-Exchange-CrossTenant-AuthSource: LV0PR12MB259608.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:50:27.9218
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I67OJpPUMkott/quEx4PUFR4q4gojlBuwBvf+vRndY6jZEHCe4b6CbhVT44dzeig
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8266


On 01-12-2026 08:11, Rob Herring wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On Mon, Nov 16, 2026 at 05:32:26PM +0530, Akshay Gupta wrote:
>> From: Prathima Lk <Prathima.Lk@amd.com>
>>
>> The SB-RMI mailbox also reports the temperature of the TS0/TS1 thermal
>> sensors on each DIMM (command 0x48, Mode 1 DIMM_ADDRESS). Boards differ
>> in how many DIMMs are fitted per memory channel and which sensors are
>> populated, so describe both in the binding.
>>
>> Add two optional properties:
>>
>>   - amd,dpc: uint8, DIMMs per channel, 1 or 2 (default 1).
>>
>>   - amd,dimm-ids: uint8 array of 1 to 32 unique Mode 1 DIMM_ADDRESS
>>     values, one per sensor to report. Encoding: bit[7]=1 (Mode 1),
>>     bit[6] sensor (0=TS0, 1=TS1), bit[5] reserved, bit[4] DIMM slot,
>>     bit[3:0] memory channel. When absent, the TS0 and TS1 sensors of
>>     all 16 DIMMs are reported.
> All this is defined in the diff itself. No need to put in the commit msg
> too.
Thank you Rob. I will address this in v2.
>
>> The allowed amd,dimm-ids values depend on amd,dpc: with one DIMM per
>> channel 0x80-0x8f and 0xc0-0xcf; with two, 0x80-0x87, 0x90-0x97,
>> 0xc0-0xc7 and 0xd0-0xd7. This rejects the reserved bit, a slot bit
>> without a second DIMM, and channels above 7 with two DIMMs per channel.
>>
>> Also mention the DIMM sensors in the title and description and extend
>> the example.
>>
>> Signed-off-by: Prathima Lk <Prathima.Lk@amd.com>
>> Signed-off-by: Akshay Gupta <Akshay.Gupta@amd.com>
>> ---
>>   .../devicetree/bindings/hwmon/amd,sbrmi.yaml  | 59 +++++++++++++++++--
>>   1 file changed, 55 insertions(+), 4 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml b/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
>> index 353d81d89bf5..f08b62133996 100644
>> --- a/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
>> +++ b/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
>> @@ -4,9 +4,7 @@
>>   $id: http://devicetree.org/schemas/hwmon/amd,sbrmi.yaml#
>>   $schema: http://devicetree.org/meta-schemas/core.yaml#
>>
>> -title: >
>> -  Sideband Remote Management Interface (SB-RMI) compliant
>> -  AMD SoC power device.
>> +title: AMD SoC SB-RMI power and DIMM thermal sensor
>>
>>   maintainers:
>>     - Akshay Gupta <Akshay.Gupta@amd.com>
>> @@ -16,7 +14,8 @@ description: |
>>     interface that reports AMD SoC's Power (normalized Power) using,
>>     Mailbox Service Request and resembles a typical 8-pin remote power
>>     sensor's I2C interface to BMC. The power attributes in hwmon
>> -  reports power in microwatts.
>> +  reports power in microwatts. The same mailbox also reports the
>> +  temperature of the TS0/TS1 thermal sensors on each populated DIMM.
>>
>>   properties:
>>     compatible:
>> @@ -33,10 +32,60 @@ properties:
>>         \[open source SoC register reference\]
>>           https://www.amd.com/en/support/tech-docs?keyword=55898
>>
>> +  amd,dpc:
> amd,dimms-per-chan
I will update the naming in v2
>
>> +    $ref: /schemas/types.yaml#/definitions/uint8
>> +    enum: [1, 2]
>> +    default: 1
>> +    description:
>> +      DIMMs per channel (dimms-per-channel), the number of DIMM slots per
>> +      memory channel.
> You've said the same thing 3 times.
I will rephrase the description.
>
>> +
>> +  amd,dimm-ids:
>> +    $ref: /schemas/types.yaml#/definitions/uint8-array
>> +    minItems: 1
>> +    maxItems: 32
>> +    uniqueItems: true
>> +    description: |
>> +      Mode 1 SB-RMI DIMM_ADDRESS of each DIMM thermal sensor to report.
>> +      Encoding: bit[7]=1 (Mode 1), bit[6] sensor (0=TS0, 1=TS1), bit[5]
>> +      reserved, bit[4] DIMM slot, bit[3:0] memory channel ID. With one DIMM
>> +      per channel bit[4] is 0; with two, the memory channel ID is 0-7.
>> +      When absent, the TS0 and TS1 sensors of all 16 DIMMs are reported.
>> +
>>   required:
>>     - compatible
>>     - reg
>>
>> +allOf:
>> +  - if:
>> +      required:
>> +        - amd,dpc
>> +      properties:
>> +        amd,dpc:
>> +          const: 2
>> +    then:
>> +      properties:
>> +        amd,dimm-ids:
>> +          items:
>> +            anyOf:
> oneOf
>
> An entry can't be more than 1 number.
Thank you, I will update.
>
>> +              - minimum: 0x80
>> +                maximum: 0x87
>> +              - minimum: 0x90
>> +                maximum: 0x97
>> +              - minimum: 0xc0
>> +                maximum: 0xc7
>> +              - minimum: 0xd0
>> +                maximum: 0xd7
>> +    else:
>> +      properties:
>> +        amd,dimm-ids:
>> +          items:
>> +            anyOf:
> oneOf
>
>> +              - minimum: 0x80
>> +                maximum: 0x8f
>> +              - minimum: 0xc0
>> +                maximum: 0xcf
>> +
>>   additionalProperties: false
>>
>>   examples:
>> @@ -48,6 +97,8 @@ examples:
>>           sbrmi@3c {
>>               compatible = "amd,sbrmi";
>>               reg = <0x3c>;
>> +            /* TS0 sensors of the DIMMs on memory channels 0-7 */
>> +            amd,dimm-ids = /bits/ 8 <0x80 0x81 0x82 0x83 0x84 0x85 0x86 0x87>;
>>           };
>>       };
>>   ...
>> --
>> 2.34.1
>>
