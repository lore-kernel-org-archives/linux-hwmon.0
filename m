Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843240;
	b=lXa58CwBG0vFMLq8cOtYqzDWnQNXK7D5m0APTuQlXfICGG3QJjrLPrwGBwqsjOZJ/PGk
	 3/650b97X7GQ9cvCf5OAJSAdCVBIdVMwLINfftSQqveo7PV5JdJpSIAYv6EDb5Rc9bnHS
	 Kn1Puft7qxaeOR7/1tyUe7734NP8KndbVQEmPAE2Yo6aERhle7JU27VuonEuD0Zhtr1MT
	 WGn2pluX0+5qfSqmFsq94YwMF2jlfrE79l/dww/D3vpPTuySlgQ5YtyrjaGezMLdJC4iP
	 JvvkVOW0+Zj0AiUjtISR1EaDgOObJUVnCvj6f6RLI95oJRuTtdcOut0O4ZPnlq++xyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843240;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=SSMPe6IjTp8+ThlWhzp4SOLIqwECYKsptgH6L7QhrPU=;
	b=MS2/VBIcMKahHYoqTtgaCOBAXi7ZkL8OVAsd3cvzlkj7N/1tdvFe53jrnyxHzE6Sjp4n
	 gdBOyxQRwgm1jYkWCs1n0A94oi6M1xLMozg6DlG8lU0qn19aNIQmzmrQUhjQhJuZpq1Aj
	 hFsa86cOTb0S/JrUyCRSemV31C1JjW1d5taOx1yc0cfZjRIwU/Iagze7VO/3fUBhwudp8
	 aDp7EMbujWOtVy7Gu6aPCTmGk0tswSKmJGrA5Nhd6IrwblrPrtEiW3aBemfaXKZizMVPh
	 VFIMSjnEYfxoDCTG9anOtpsBtMaQJgi6KJDS8srLtR2Hi2ZzihLu+RAFq6n6wW6PlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MbuzB6yc;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FA9606A684
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 22:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FA9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MbuzB6yc
DKIM2-Signature:  i=1; m=1; t=1798843237;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:aah9c6gJ6VwlQ4/DvKXMuj/WG3Xt
   HSQCmHGQ8ygmP5452ZIhHbbEq0WpPJ1myBWbKKSkw13qe8NVFNMVePplYf9zkZf9XIClyOI/Apv
   WABYozMShmhDcwDUdXEpodsuBFPoZjoeU/H83/PjS4Zr69RSqp661+5saMjYuh3fKYIesOOFir9
   vXrv45PQ1B645+WlZQo4Ilp3S3/rLJrZWxzNq+zVjTa1J9qZUAdgnkqynLje7ZNO9TXACrEWpMN
   j0g3vxNABUPS4yu+8yjFU7WxTv6O1l7GEBd6MejJMiNKZ2u1M20AEQ6R6TZ+W6RhrvHOCGUi6Mv
   Zc9lLUp0ScnMAQ==;
Message-Instance:  m=1;
 h=sha256:
   FvufAVmmTNZQo9c0Kfze9mWQ8+X8+gar3YY1MEA/j5E=:
   o7z6sUTe+D1Sx7hZ/ZW4S/fHbBCh7tMxlpidKF4Qmi4=,
  sha512:
   KcJsqXPKl4OfTAF+h5pLiL+qQ2+UMxLgYRQwfNMpLxAr3R4mQPIsEBpZFYBPtS5aNp5JpfygQ4mGDpAjflrGJA==:
   UpDt0k5peKHPJOuWHiYy/87x2/zKZ3LzTRjxUa/AlMHFYR08zsnShgqpBmFfI5XG5Mo+LD7ge3k0Ga6YRFisSg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798843236; x=1799448036; i=w_armin@gmx.de;
	bh=SSMPe6IjTp8+ThlWhzp4SOLIqwECYKsptgH6L7QhrPU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=MbuzB6ycioDOB6K4TjZf+9f8WIL5sk0uNETWOcac6hyobMF2u2lJ21JD+fP9j09Q
	 DQLebDNk0/HJFqKn7gPgvBhbSKBUvUq6vCa4+CdVQGculJBTpatPSuZAQv6DDZogL
	 Zdf888ELpI1o6PAl9vsTfsdeODS2Po7bC4SEmFPJ9DNjh71bidcBAx61r0jnTie0J
	 xLYThWXtA8XPZw/01m2E/K6Co+Fe72zzBlSlzbyMSPKvAdj93JZLirnFH1X5uNm8x
	 eL+Kc1kqIWESwGu7+YuKs4kch3XdmPesFyQbwbLpqjQaDUdHfLAU+pp1vphGTiwMF
	 +eWxDiRiwQLTkNwQQA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MJE6F-1y02hO46Dj-00ToqQ; Fri, 01
 Jan 2027 23:40:34 +0100
Message-ID: <6984ba85-ddae-4d56-8d39-e517dc4836ce@gmx.de>
Date: Fri, 1 Jan 2027 23:40:33 +0100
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
Subject: Re: [BUG] hwmon: dell-smm: Incorrect fan speed readings on Dell XPS
 L702X
To: Pedro Mac Dowell Innecco <pedro@innecco.com>
Cc: linux-hwmon@vger.kernel.org
References: <CAMPEZVKJFg4WoA2rDEYX+SGEYkx5hfmZtqYztcsXz=0-M_vMzQ@mail.gmail.com>
 <4e36e029-f3f4-414a-a284-3281a30d8639@gmx.de>
 <CAMPEZVL1a+0HEm+VVyXtDozE8F87WvTQgLLjdbEyawsbUjwz9w@mail.gmail.com>
 <6a02da60-90c9-4db4-a453-a6f4edebce88@gmx.de>
 <CAMPEZVKBdx0tBqKsiUsrRYMMz_EP0AZs3kA8oWysCMUM5Y5JBQ@mail.gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <CAMPEZVKBdx0tBqKsiUsrRYMMz_EP0AZs3kA8oWysCMUM5Y5JBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:6BHBSIvTTPUtiUIDg3Da5t82KC8KSzEin4nMDiqw5CFFGmiEnCC
 XoIgq92r5oerGUQY3DpAenjHCcfux77fCp/IbQ71Yn3Z41x7r87PJnE8xNz6y9ruWpgHgPj
 eCfpIhvyBONH9mlqBlSPTXsWevU1WWy5L+yoM/Xwm/S64PaXRg8KPY3lFL0WSQ/Mw8HhvZs
 tBBLdHJyV2EpC+tdVzs6A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Be92GoVDmqI=;sYvsmZbdREyVeunN2lfFMv/Csj2
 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

Am 31.12.26 um 15:47 schrieb Pedro Mac Dowell Innecco:

> Hi,
>
> Thanks for the driver. I tested it on my Dell XPS 17 L702X running
> Fedora 45, kernel 7.3.11-300.fc45.x86_64.
>
> It works. I loaded both modules directly with insmod, without passing
> either fan_max or fan_mult. Here are three consecutive readings from
> fan1_input for each module, in RPM:
>
>    Stock Fedora driver: 72840, 72840, 72840
>    Your driver:          2722,  2961,  2495
>
> After restoring the stock driver with my usual fan_mult=1 workaround,
> I got 2428 RPM.
>
> Thanks,
> P.

Nice, i will send the necessary patch upstream then.

Thanks,
Armin Wolf

> On Thu, 31 Dec 2026 00:22:35 +0100, Armin Wolf <W_Armin@gmx.de> wrote:
>> Am 30.12.26 um 23:30 schrieb Pedro Mac Dowell Innecco:
>>
>>> Hi Armin,
>>>
>>> Thanks for looking into this. I've attached
>>> dmidecode-L702X-redacted.txt. It includes all 72 record headers and
>>> the original manufacturer and product strings. I redacted identifiers
>>> and password status fields and omitted the contents of the OEM and
>>> system configuration records.
>>>
>>> The cooling device entry (type 27) lists a nominal speed of 0 rpm.
>>>
>>> I'd be happy to test a patch with my local fan_mult=1 override removed.
>>>
>>> Thanks,
>>> P.
>> Hi,
>>
>> i attached a patched version of the driver, can you check if it
>> works without the fan_max module parameter?
>>
>> Thanks,
>> Armin Wolf
>>
>>> On Mon, 28 Dec 2026 21:24:23 +0100, Armin Wolf <W_Armin@gmx.de> wrote:
>>>> Am 23.12.26 um 23:43 schrieb Pedro Mac Dowell Innecco:
>>>>
>>>>> Hi,
>>>>>
>>>>> I noticed that my Dell XPS 17 L702X reports fan speeds between 73,500
>>>>> and 117,180 RPM under Linux.
>>>>>
>>>>> Setting fan_mult=1 fixes the readings.
>>>>>
>>>>> My system details are:
>>>>>
>>>>> - Dell Inc. / Dell System XPS L702X
>>>>> - BIOS A19 (unlocked menus / mod)
>>>>> - Fedora 45, kernel 7.3.9-300.fc45.x86_64
>>>>>
>>>>> I tested the driver with and without the parameter, with dynamic
>>>>> debugging enabled. In both cases, the BIOS returned the same fan speed
>>>>> value (0x0992, or 2450).
>>>>>
>>>>> The readings were:
>>>>>
>>>>> Default configuration    73500 RPM
>>>>> fan_mult=1                2450 RPM
>>>>> Restored defaults        73500 RPM
>>>>>
>>>>> I also noticed that the nominal fan speed query returned:
>>>>>
>>>>> SMM(0x04a3 0x0000) = 0x04a3 status: 0
>>>>>
>>>>> There were no further nominal speed queries after that.
>>>>>
>>>>> The workaround solves the issue for me, but I thought it was worth
>>>>> reporting in case it affects other models as well. I'm happy to
>>>>> provide additional information or test a patch if needed.
>>>>>
>>>>> I used AI assistance to investigate the issue. All measurements were
>>>>> taken on my laptop.
>>>>>
>>>>> Thanks,
>>>>> P.
>>>> Hi,
>>>>
>>>> it seems that your machine does not support nominal fan speed queries (0x04A3),
>>>> so auto detection of fan_mult does not work.
>>>>
>>>> We can add a quirk for your device, can you share the full output of dmidecode?
>>>>
>>>> Thanks,
>>>> Armin Wolf
