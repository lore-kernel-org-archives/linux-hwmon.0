Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051074;
	b=mLZRwr3DrBs4AKQPz+MunI2VxtCDXfNpgj7h73FeNH1d/8eZG616QDfAVUKgMR2EW/Ri
	 20FmpQ18fhFAaNkEE8Nz/31xw2rFT+wwMkG97FjO1EPk0npiSakvXRqWkTI8Xl2noyzqn
	 1qJI6ywuMCAgs5jGYz1TrNUAv5FvpJtdbSJuIM68VAX1HEyf64u+hihagtGpoFqnf0IUn
	 WczYmOzx9D1/2K3e3BGxvgtxOjd+l3fBxEJqJBsMLJtKvylGoXYJ2c3rLZYjwCgakcAOt
	 CS9IhS6y9nSaEtqlrFcEImJMtJC9M2PCxHq6jkMyjEtLmYNbGvpfPPiogJ88+ZTaxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/7Pgywgzhb1KFwhfiAeO2LhVRn30mBiB08Ysi05zE8A=;
	b=haLAXRteoVgshsutL1mDLU+eBvrIZKCv4W9pb+79CXv5PK5X6Gjx24hAKgwM2lKPLBug
	 pF7h5/He5eaEayyG8IO8Xgb/dmWqdkNTDgni6CTRLtrMFK7m9ejWAMocbKdYfr6OqKG3v
	 pGBEBheV1putv+6BwrtTDZ4phTFWFlR1NSQIF8Q+Wa9g/MmIiG90fUUAgI6EnsJh6shRE
	 7OQm6+AslBPOKhAwejRgsWPVCSAIxh+/FVGcaFobpQl9BO0nPsGy1n4rbFmsgQaRs9yd9
	 zrvLxFUKYGw4wMjheFv8+z/YI0Kb7pCgHHyvUXXW669KCONkBEZkSb1YOaSbwUU9MUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnUz0yG;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9D2606A320
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 15:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnUz0yG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6228747f8f.2
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 07:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796051071; x=1796655871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7Pgywgzhb1KFwhfiAeO2LhVRn30mBiB08Ysi05zE8A=;
        b=awnUz0yGCvTkp9Zf45EIn11XE5W5BIAqeC0H+hF56eeemzjuANpR5jUo19/Y5XXZ1X
         lfiRRu3KXE3rL+Cd4X2MErjSh9JkY/YFMkdXNSLjD6SP1yIROwEGqUcRkKrOtvZS9JZ+
         tag4JUwL0A6IHZgrAkGNyosqnkzkzo+vFOJuo+6uJG8UWMMNs05Vw9xLI9YhfqnOoXje
         YshA16O/ve/Whd9pMmFzs9s/MBZ07dTCDw+Kwk3e9Qa53zqk/gmGnZnkPQQOpXWa26ie
         GRfpSd0sF3epYBbq1k10B5xjioAfIBoRAyydxIoLx9I/nZbAvXRuVkicLoruWhvHFVGH
         zjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051071; x=1796655871;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7Pgywgzhb1KFwhfiAeO2LhVRn30mBiB08Ysi05zE8A=;
        b=NGK223fUCLIIzXtvYwnOPKuhRmrMsGM5qL/138wPA7rm2BhuiyKJRAB2ip4xdESiKU
         joFscTTrMaMqVAezUDuVqjMx7h+AWuWw2Zaj2aWT5CtaJ/6lIr782Idq0WBFm8rczw0u
         dP0pvgyneOUbuorF27UI47pfkCXN8SCD5T4WySJrKGW93BDI0bkqWREHxB2cQsoMupdI
         gBOhmi/jxtZv/tjm1tYSVkj/z9eVSc+IwfE6v8WNX1v/OJ14DUpiWbLTdNNoHG+70JV8
         lu5q7zb4RUZa1gJfnIMq1pH9hi/KxzWsz9kFDHC79MHZdsnUtsSr6pQhGlhACu9Zy4Zz
         dLbw==
X-Forwarded-Encrypted: i=1; AL+hErHHVolI/xeiZXCgInSAn15OQ/pFHOXwypsEeHKnpGGS5n2wF+RoYVeKFtixjU0iRZUkCArb4vwfr7d4HQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ehj6eOk+rEYdWgfqRCz4muI4fU4FPPx6rAxqQKDY6bUJzYNl0
	bGD3rrnPXzdarnSHPQhCxSlZGZpQAy5Iu8w8toTkaLIS8KEJ3kD4gr0LtOgF6IYThAA=
X-Gm-Gg: AZFdTZdhuYcxHtHS550UWqXUNA4ZgXZBhQeMdq4C21mFN4wkcowL0b71uLinmTgQ1yp
	jlrB6k1lhmOO/rfcJZNP0q2fJVWRQLkYp0+lmCVIK6l40m5vYcPbXyO0fC3LZn7a0VHFg0C+w0o
	uJfqOLB2DXwAPyA2uTcb5shkkuWbSBq8NsIQzqg6XjbK64NCo3jRjLAw3hN8M+Ex/6ns3Sdq+A2
	1HaF47itmhcwCThVep39mw0oFUZgvkznc7Zl9UIxjvgqQqWmKDwExZPYAZp16hF0UmSll1Jpkbi
	R2pHuXmtdBVrijtP9kj1jJFXaEl4OrowqVw7IIOSa1cW2kD3WJM/cR3NzsJkpg3P0tLbn2q6TCc
	qjittIHT/o9kVBclSjRprSbD/RjKK/eD/Eig+hu+CIyUcMl9dslypI0JXiMngO1qRIuV46hC+rS
	+1HiTkqa29+G/MQ1lYTR9KwPpS4FnlKDxV0vxOAGbjhyUjMy9Q9vGI8Id0yWrAZy7qPMCwe3wAk
	CKxN91Dw/GXg8IioR4UIS+UfR0eKuezHZsEjQ7MaCdAYqaDOyqQ2DrXSEPwQBHhIg+PdPYH+zeY
	6jlObsdvOXeKRuqcGgVkYoukSPkK4tXuLamV1qcG7gdl3H6tLiLBISmr5AqwRC+brg6K24NfUpS
	rS2LrN8CQ1C6rsPP6cIYk7ks/RjM=
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr65116247f8f.4.1796051070807;
        Mon, 30 Nov 2026 07:04:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d? ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm64501194f8f.4.2026.11.30.07.04.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:04:30 -0800 (PST)
Message-ID: <0324d038-c9f0-40f5-9b27-4dbb25c2beb1@linaro.org>
Date: Mon, 30 Nov 2026 16:04:28 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v7 3/3] iio: adc: add driver for the MAX34417 Four-Channel
 High Dynamic Range Power Accumulator
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux@analog.com
References: <20261123-topic-sm8x50-iio-max34417-adc-v7-0-d8f87edc5086@linaro.org>
 <20261123-topic-sm8x50-iio-max34417-adc-v7-3-d8f87edc5086@linaro.org>
 <20261128203811.3f4a626f@jic23-hlaptop>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261128203811.3f4a626f@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 21:38, Jonathan Cameron wrote:
> On Mon, 23 Nov 2026 18:47:46 +0100
> Neil Armstrong <neil.armstrong@linaro.org> wrote:
> 
>> The MAX34417 is a specialized current and voltage monitor used to
>> determine power consumption of portable systems. The driver support
>> getting the channels voltage, average power, accumulated average
>> power and energy over an I2C/SMBUS serial interface.
>>
>> The MAX34417 datasheet only specified on how to calculate the
>> accumulated average power, but with the Sample Per Second rate
>> we can easily get accumulated Energy in Joules.
>>
>> By default the IIO driver only supports single-shot Voltage
>> and Power sensing, but the accumulation can be enabled by
>> enabling the Energy IIO channel which then enables the
>> Continuous Accumulation Mode.
>>
>> The counter is common to all channels, so when reading a single
>> channel we will copy all accumulators to registers, so in order
>> to permit reading individual channels we must accumulate the
>> other channels in the driver when Continuous Accumulation Mode
>> is enabled.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> Hi Neil,
> 
> A few things from sashiko.  They seem on the subtle side so I didn't
> spend the time to figure out if they are right or not. Please take
> a look and if false positives just reply to say so:
> https://sashiko.dev/#/patchset/20261123-topic-sm8x50-iio-max34417-adc-v7-0-d8f87edc5086%40linaro.org

Yeah they are right and I addresses them already, including Andy's comments.

> 
> This is a rare case where I think the ABI is complex enough I'd
> like to see some documentation. Add a driver specific file in
> Documentation/iio/
> 
> Talk in particular about which interfaces work only in cam mode
> and which work only when not in cam mode.  Ideally keep it fairly
> short though so not too much to review!

Ok I'll add it for v8!

Thanks
Neil

> 
> Otherwise no additional comments from me. This is looking nice.
> 
> Thanks,
> 
> Jonathan

