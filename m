Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508936;
	b=O9c6ONOInvbk9fJFbqdAK40nmEAfRhj7GHzMw4LVG4erQFoVCjPTky7p2Mc+TGcQr/De
	 zmd4uPmiqKZvjhqfiBJuZOjI19p7sfCh9PmxQmjAJXjJq/tYw2noDNIJno4TyqGahcdQr
	 TH4rCjNTrXy9XsOOJFsSmqNaoRx/g6ZLwlotUlx4x4Rxy7a/4ancTdpRzgnF4Lsi990M/
	 gH90nkKxo2AXk47oWV0AXPZbMeROj37b72AWkp6XXcxh4nA8pEl3uBUjkg5AJa3PnbD68
	 2JDm+9ihj0+FbSqPNFICEYbLv0xoIx8QCrdaoUQhTakxf3bEsKyA82JUqTEVyHUV7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
	b=1gB3IGOjBWbZCJGy+lCtZWP7d19J1SC/Ro08am6XY1FRNwEAw+Gn4uwmW05d4n8bPRH5
	 A7FYXXY6DdbZO54knxcelSlkzVKjTFuy4KvHw5DxwOLPmyBlgCFMrnO0Qwdz0H5ajMrpw
	 i24A4HWKqA7uQo5EUz+pGjjBH7Ak3voB/1vuGkZd8Vu9voFRfaIyXMxRw5Texv0DJVzLA
	 Tn0lpeM+F0JMhwSR+uEakbWHGOzdXLy459rieLe6LAdiHKZxAAoigfkpcERiFtpycya0u
	 ydgIrP11603j4aVWdZUYUHZRf7qmb1HjT7dwn+8fBuAbOSGhBsyi+0iPy490if8pUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo1fScHX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6912B606A331
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 12:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6912B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo1fScHX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQq1U1023183
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=; b=TMcM5AoveiOpCI1c
	UJI+WJadFvTqWjn2/l+0H3R672s1Nn3FIdwzez0V8RL+Y7pEwdm9lN2iClwzQ6jW
	J6Yesk/o+kYMqdNHmEH+8YpIamBPbGC8l7TsxnlaePCTqFXNh2iIFX4jT2S9bNCx
	m4rrWEsm/qH4GXPaGx2T1Yc/LxPk8vIBMe03bJQqN/cSYIg0Yz2W7+m4Y1N60ZsG
	BI05c0VvtoNOU2dum2VjbEmcQ54PTRaZKWmAXSkXq7/qp87Z+SGnr5l128kms6Sn
	mWsEQtTpXtpFaP69XpMaiQ47/HVPUwj9LUEbT/UX5Jt6z2awbox4taTCnxfqMDwF
	2v4b1w==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3f12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6e55fe73466so22219eaf.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 04:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508934; x=1798113734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=jo1fScHXzkPc28kxAAfho5wtbCh0gGcsXbn+6ftg/xSHr3miQCIHwLtzNFfy/nH9Bq
         9Zx5gEOiodEDRl2nHdE4dCpjUZgtXpw/C8YDCJfx1D7SOkq13tb34PcgPIMKSMU0L2pj
         jgPCDg7NlwGK8EvxLFTpfz2eIFLYf38Ju3R5VT8o2+ci1nnn2GfqVpb1oJCiOwqxG1uD
         xJkGZRQ7ZHNMlSMgo78qFvKo/BRZ9qzBWiWl124hYhxv4rlMQVtXXgcTL/DQplc8W5Gj
         25PLab0EtQsoTynio7xWN3djH1Xewd9nKcKFUH6KWUaBSMVAJsA5nvzIxk5h+T28RF2L
         k3Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508934; x=1798113734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=p4CXQEyo9MzTa0tJIRy2qV61ZI2yKis7KrPsSVAgHh02Ugti7xD4b9gWCIjIbai8cg
         4SWR23PGTDMIbKYm4TbufM4cP1M5KubK7zVWAek1ozQlOsJBJ49zYwfhlMLvu/FfuIpX
         agEDlwWuw9pvC8O1NCqG2llVqRYUj25ifaYkH96bBTw8GzLLX14GnLAhtKyWITzSHKQf
         LIPEecFCzrvFpb8KrSm83nEozATWHDCErTUMEQFVN9DxPKy4eCMUsNWBP9YHz7RLguo/
         RVDOPqz/sZXGYbtriuAS+wH9HVQIKcA43KZOcI98x8lVBT6Rvx9luynQs21pz9bzNFje
         Nk0g==
X-Gm-Message-State: AB4q+uEXC1+7xtaHq8TetiAvtOZ6vOlCXTE6beu7/1/eJZpF9Ys+KYrF
	5mFq6FbUw2OZnC3OqTdsajIdzhTekbc34KeXIF70CMhNPBYlmC9g263W7LgACWArH2Q+udYEH7F
	5v+wIHGz+9/y94Xo7s9r8u1JbRaZXUW/p91dC9GW/r0VlWHSYa+T8hpSSCXUyk/lRWg==
X-Gm-Gg: AZFdTZcES2wLDKbfEd4bKHznVSg3j7lQS3QVeLC0QVppPGP/yWGOsUJOZt3EOGfLFaF
	Tg39emslKDe3RZd0nD3ZsmkDLb0eg8FZaxskCOxW7032bvnUng7FZXCeEAWfmBGWjxA8cbQl0a0
	gqhM88iAE7SnNA211677LXmtPAGro21hAAfBLcW0kmYwL0anxjVLv4GJIQqp9NfLy4IcKvMu/o6
	7ruzRS4/OHoryqsRR2+1p6NOqQWUlnP8A00ZFV52TRHctNzfmYDX74iL+g06Hm/8He4IHz7G+I5
	Za7alJ9/M6R5t86zEm8SKQYDelBX48pgyXoFC1kHEvQMlj8rnqRUFVesEiiiLYe4M51riFhnDyc
	/D9R0fSA+O6kqi3vulmc8ZgA6f5XwMmvrCkYFRf2YwtEPjbUWiz8r+QKiuTujYMesuLVhAgGzg2
	CT8OKEFw==
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101281b6e.4.1797508934145;
        Thu, 17 Dec 2026 04:02:14 -0800 (PST)
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101207b6e.4.1797508933573;
        Thu, 17 Dec 2026 04:02:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm170053966b.0.2026.12.17.04.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:02:12 -0800 (PST)
Message-ID: <bfb4e80a-284a-4c47-a2ec-b127744e6c4f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:02:09 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Guenter Roeck <linux@roeck-us.net>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
 <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
 <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: CLl5-KXr74Fpi2Ui_CKNBSPhJoZC40NA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX1TF6QphtVdWo
 5swZJuFKtPjxkk5vg18tdJ4J8lU9hl8c/mRBIXA+doF5ug0gaYQHFEv8UvGZx3fNmKDDzKc5HCR
 cIXQzu9xSYxQ7e8uKiC1wquBSt+EHNlubXvkag8+Tm2angqd005J+rhrqXyOYLU8dCr5hoEbp5v
 NFWEPeTOENAgRb40iWu45XNaBuSua47nVceIjgQyMmGQL9eDErfmbcH2p6fLGRr9afrsijYXCd3
 GgSso4UH/7RlaD7DEuZ+HYssctKH/kVceFjXPh0hL9cyHT0RIywraNTfckM2gIVfA7eMhZFUcsL
 ekv99JNpG2UxBL7X8cjT/qTUpjXMEwuRSiz5syh20lIyj58RY5FAprzoajxd25WIPG+qO1eX8Dp
 5awLWkaYeEfcjWjDrHpQnQ1luW9J34RrDji7VdbETqX4wu5vLF0ChD0ZRvkE3/UM6fJAk3MGglk
 /V3tZa4Bcb18HbZmvMw==
X-Proofpoint-GUID: CLl5-KXr74Fpi2Ui_CKNBSPhJoZC40NA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX75waUzCTRpI6
 3M1doHIkGIQ5OJahwdXKsIjomNvi25cVLns0zPvkb3qmopqrEgELUikXj/BlpZjq1+GK4LPvBeR
 FZzcBbEu7v7ds6uBU9kJhYap+0lWk1A=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23cf47 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=DBlh3qYbkfOjP6_FUZ4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170047

On 12/17/26 12:42 PM, Guenter Roeck wrote:
> On 12/17/26 03:02, Konrad Dybcio wrote:
>> On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Hi Konrad,
>>>
>>>
>>> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>>>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>>>> hardware monitor. The driver exposes battery voltage and current
>>>>> monitoring through hwmon interface.
>>
>> [...]
>>
>>>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>>>> +               u32 attr, int channel, long val)
>>>>
>>>> Do we expect userland to program these, or are the default limits
>>>> sensible?
>>>
>>> There are some usecases where userspace needs to modify these settings
>>> like in different ambient condition.
>>
>> Can you elaborate more? You're adding an interface to let one
>> completely reshuffle these settings, so it'd make sense to give
>> some background
>>
> Opposite question: Unless I am missing something, those are standard
> hardware monitoring attributes, which are traditionally writeable if
> supported by the chip. Why would this chip be different ?
> 
> In other words, this is not an "added interface", this is expected
> functionality for a hardware monitoring driver. If writing the attributes
> is supported by the chip, it is expected to be implemented and does not
> require explanation. _Not_ implementing those attributes as writeable
> attributes would require explanation.

Right, my point here is questioning the in-driver presets to make
sure that this hardware is reasonably configured OOTB without a
need to defer that to some bespoke userspace daemon.

Konrad
