Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489469;
	b=hxwRVaSsbFYEAgu+UKmb/20faFPG+94+m6jEY9XxgNlnSvCcI4VapxBEZ3WzWobXp3ZU
	 YU7B/zqZgqHSEggp49CbKFyT8v4YsnrP/CeMaqM1qn7q8GzaIGEdFW5zSh+embMb15yck
	 POfwAMhgynGRxdVVXRBOYXiSDl60rgBBYkaMvEv4HBpCVRq8eL0Gh4w9zTco1+W8Io9iq
	 TTQf9moW5rH20YeU7enfK0edsn6/fCvX4BxZo2anML00ngGDQGzIoMV0FYazBAR11Xvmm
	 ooB3qHtwk59YmwLsFjH/KasE4G9qWXHbV09IuiOxV1QL97x8M6nrtd4sv/BupagDqbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489469;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=SMHITAteRo3TQ1LA2hMtVsmGCPhZa2TW1kulgR2k/60=;
	b=h7A0suxU15ZIu8xQZOCpHCjVTcpDq/6KotO+iZvYJ9ibXVWFZoCPDaqi2vLe9umQ5nc6
	 CP6DEWJpMdBELTRalILnMCI+CD0wA8vDnp+9rYUeMRU0ZRE/FeEzpiEbWX2DLse86epId
	 Wccou0RuNHhLMbqncqEblHDrdH+hfg8lt6MKbbOR0iNQu91VJtqeQJ7wgsBkKEdgb6NIH
	 lQM7sdToAHtYACd8k8aowXBfndCY98RxRPkUkL1KY+BDWC3dvUmJ9ec5aP0VoXBgTXUrX
	 35YeE4HyqZa4PBe6JdXl9vqGgKx7OxZHWDhIIdmvptnVdmaWeObadU4YlqlaCq4SzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Fk4ktVin;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB4F606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 20:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Fk4ktVin
DKIM2-Signature:  i=1; m=1; t=1798489466;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:HubBIpnttHQzhEOnLc3wWbmhbkPE
   WaGPrTzEXLrHMKMIPQuOoPdiB3IDjT1pTAwzj+qW/3JQH+dHKgbt/+FB2oF8X3y+Rk4c7ysgljY
   zG3FvAt2+KhqBs4PTdBdt2AUaQV2wcvvnX4cZM09haxpCsj47T35sczuDRSF1k+Mt8PWFTuqhQH
   q8TUIQW8EOJ8vJJCtLXrxEeT8l/ybv3oRZ54SegxbnbYtWKH46lKMlazbuQCGgqefih/hJR+lO3
   aFNkdNQult8bHSwSszUbm4jIsBYhIBheQ3WXZPOlufWOqw8yT1Gxknhdj98yUkTuSYTD8rl16q6
   6TcfMYvmXk3GPQ==;
Message-Instance:  m=1;
 h=sha256:
   bkQHrNWhAIgfy9s1kUAC7VelPhHd6nOhn7H6P2aUfnQ=:
   +C8pk+5SqzqP8D8hl7daHsU5lUhpb164LhArC7tCXm4=,
  sha512:
   jnKEmpzra8LbcDJ+dOQdHNPILDcL9WvH0FqUtkJiQERts/qE6Mjd0RUSYl44oAUWzzVF6WudHrXYXn27Z5NzFQ==:
   o9bjY9RJeUJ92g5+od1Xe0ibSScHXMtayBtkmsM/84xBDd31x/dtxzP4XrgQ/O87qhIlaiIAoKeWUYzA1sPGtg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798489466; x=1799094266; i=w_armin@gmx.de;
	bh=SMHITAteRo3TQ1LA2hMtVsmGCPhZa2TW1kulgR2k/60=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Fk4ktVinixyyaoGDs3MOAYE0DxFyZ9/JF/krio6hjEHlst4yreatyZ1LESAQkMCF
	 LwiHUdAyMHdsR9tSnVTREBkUr0Be5uG6qP3VgDWKqzAdNHzsAmK5S3HaaXDzJQqH7
	 BUqafyK4Ql5zGkPIuDhHLUZlrCFYZ1yC/qRHkUMUmRh5r+R3dwVUatlNssvA3LKzw
	 9ixCvbFXbG/Z24DjtFUN2zAl8viqy99/VbKMHtEzHf963v/ZQ8gtMgrK2jHDhHTFH
	 VZHmsd59X5EJOslHdbFx/3IYSYDF1v4144ZXkNoYwUXI31pLN7eXUEjer5cjgAZjj
	 WiuGOGvqSExZlK9/Sg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mel7v-1yIhwr24tp-00jrR0; Mon, 28
 Dec 2026 21:24:24 +0100
Message-ID: <4e36e029-f3f4-414a-a284-3281a30d8639@gmx.de>
Date: Mon, 28 Dec 2026 21:24:23 +0100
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
To: Pedro Mac Dowell Innecco <pedro@innecco.com>, linux-hwmon@vger.kernel.org
References: <CAMPEZVKJFg4WoA2rDEYX+SGEYkx5hfmZtqYztcsXz=0-M_vMzQ@mail.gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <CAMPEZVKJFg4WoA2rDEYX+SGEYkx5hfmZtqYztcsXz=0-M_vMzQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:n37ptb3VeHclnZ8yrrYlgiqV4lrhmfY3T/ozOHFwpzHum2LmEBg
 hg8539xhLg1MfAdYOuIc3iPysDUmF9VZHgpYeUmlc3+SO3ja+zclS1fTzRdO+5NE19UQW90
 ict+g5eylFBpMQVajQ5KRTjIn3E2mMCjt6Osx35NvnOc8GAtSCG04qOQZxSuvoA81P/12yE
 6+DKFw7+cXo+TTteWa7pQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:zoNkXyGTzw0=;hqLFNA3Ja7WKctUFbszWfrObe02
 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
 TMwe4E8AyU/O2DijjD2rmHA1

Am 23.12.26 um 23:43 schrieb Pedro Mac Dowell Innecco:

> Hi,
>
> I noticed that my Dell XPS 17 L702X reports fan speeds between 73,500
> and 117,180 RPM under Linux.
>
> Setting fan_mult=1 fixes the readings.
>
> My system details are:
>
> - Dell Inc. / Dell System XPS L702X
> - BIOS A19 (unlocked menus / mod)
> - Fedora 45, kernel 7.3.9-300.fc45.x86_64
>
> I tested the driver with and without the parameter, with dynamic
> debugging enabled. In both cases, the BIOS returned the same fan speed
> value (0x0992, or 2450).
>
> The readings were:
>
> Default configuration    73500 RPM
> fan_mult=1                2450 RPM
> Restored defaults        73500 RPM
>
> I also noticed that the nominal fan speed query returned:
>
> SMM(0x04a3 0x0000) = 0x04a3 status: 0
>
> There were no further nominal speed queries after that.
>
> The workaround solves the issue for me, but I thought it was worth
> reporting in case it affects other models as well. I'm happy to
> provide additional information or test a patch if needed.
>
> I used AI assistance to investigate the issue. All measurements were
> taken on my laptop.
>
> Thanks,
> P.

Hi,

it seems that your machine does not support nominal fan speed queries (0x04A3),
so auto detection of fan_mult does not work.

We can add a quirk for your device, can you share the full output of dmidecode?

Thanks,
Armin Wolf

