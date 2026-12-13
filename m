Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168232;
	b=cNG5pq8E3Vbxxb7K92ef16mahLorMosxE8RBHj9Qlvg2Yl7al0pnN7/gKck3EhZTK7PS
	 rH2Jz1jMJCc6vKBNCmvUid1QrezDbT0PqLzYGpA9mACwr/r4QWwoZdRa5DTIpEtvAYybI
	 NsmPdjazZpNNtM7/72pc0lM9AJzlxKQfHDaPf0d7mF2DtZWGOOSc+y3ryDWe02nGmXY0F
	 1RMF7WYYJei1XNfRsn0MVBm8M/9MvaYpSz9WOlQLkMyiaOpstrHvq4I1+OeDeT0cgb2EO
	 u9NBoG6PAf6Qk/CCvMIpY4ZIwymDgMa9feD8WLPxg8ITjCxao5T1hRTg7LnWE2z2Brw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
	b=Su4l/PhFLkbkLxZJrrK6tURDj7ru7cSfSSp20mTIFWEJFy7+xPfBAgTsNPV+nL+MZZCS
	 oEAP0E0FOliiFpkdYniA3I2jLCwkgB7d+OqMpYLYK5OrXy7zkHKIzoxBEOspi+q4Gqvbl
	 wnt98Rih3jQ0dgffCSkTrHZ3Rjfk0wV/BC4s61Kjsui/CQmK07ecwgVDl0O75sz8eS5ML
	 xIVS5FKH20LTA2fOo7caWVxckI/8LCD+mfhRqZWoUbkI+9tWvmkbso6kF+RZYMp/ayy4y
	 8wpvdQ/gQMMFt6NqeCNCWYXw9VqTXEJm4nulLcdbd6WBWOZm48hS/0fmqXc2J/vVflw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3060E60A2616
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 13:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3060E60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so3169905eec.0
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 05:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168231; x=1797773031; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=dROQ8FPtgfbfUk1bqeSqKPdo2K9ZjBN7aV/Nj7nXXibg4+gQCdsw2/74VlTAFte7LX
         bBAl5w3mHLtwTeTOcsvj8NBG/AImc0HW09oGjOKH9NvlM0zKdB0a+CWQzBV4Ixc7aZWt
         Yaoa+kJ5MBrmTZNve+fpUnIuXi8AeSP6OIRNhvfY1aG95VKuSksMHGU4b5IA+4qcALZL
         6kAIHJ1h5RKeIm8XbpbKdaSC2HRlubGd2oQ0lz/9VgJVL/tnqWJRVhslD5+QNGPaAiVN
         vmmFjPOvrOJT2AhkjqAed4ndSSHas/SFMbht8U+jlNKiEsCinON4X+cKdxmxTYj1Kg/Z
         hr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168231; x=1797773031;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=nzngvbkq6/bXSkmYejeTrofM8AGuyRNZG3unlEA4mijJE8DtlGXymsvQdznxjC2tVk
         ++duEzipZfcm6OWQsRCGoGVMRi91HuFg6YA+zZ2enZZCjwDMpdsLU2jltLBgmrXo+AWn
         VISKkAVlqpJ7n/8otWIh3gKDCVUjKvvHGx7fg622/7LqzMiwtrGi4L981BjAuiv++Mq/
         D4kWsiwyD06rR4kKaitruk3+Q5xW/feIIqXYUsnDzgnIPw0Qii6vHdM61HkuXlgzHenM
         tix70SiI3zGUfE435DyFft+LdnQDcbA0xVT9d+E+dOXUxtJ2q0M/hXYXz1gl3nBLMVP8
         oCHg==
X-Forwarded-Encrypted: i=1; AL+hErGHmKg1h925rkPlB0b5G7ZAo5TlqsLcf2sbCADqZYvRWUNKY56pKjx97qugekbHW4sKMesqBvnId7to6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7G8ANZTGgWZYlPcpat80S/ZVioI73x2CGkqBzg3VGef5KC1na
	F1IzQFf02dIzbKrNTRqA6W8kb40hJBqsXgS2DUfwBE18aBLM47svwlS7
X-Gm-Gg: AZFdTZe2XZOP50KhmYpEPI4U6vRNauRDF0Jw9XqYnTV9nha8Q5K6txCIixx8Hp8ox/4
	2OP6+aBNYMtCdm1pWw+Wc2Gh5HLh+ZkddID37dC3ylv2TrOrLuUR1LILz4JXqzWvhKufMGrO+T4
	jr/ezpT32cCR70RRhc7XSph2qG1fgLyBVqKv3QGzHOQt8/l5zlbVCVyMmFefutlIcbx5PcnvO9q
	Zvh22+AkhWcaisHpkdhXgR2ha7st+TfIYwbQD33B2e8mCkOUPiU/hv3Prg9OSICpzvYjNZwvAXg
	o/xZepo2Fe4MKmtykVy9wFG3O+u9YnHlI2jJcI46NSg567wqjZqnqUdwSc+G/HkgWtTeJcxIQfO
	1FnLYF7zOvNHX0Z3XPM+c5bDUuOPzxOBNuWn8lxBSM/rjYbWHADd64Biokv3ltUQyjL3AmvtTPx
	ixQk2Nw6gBVyV43QwceoMb0fBf0XUofQXUOxle1BzqKBAEOzX8v5kbR03bLUXaSg8YAfYIbca8g
	qyXtLQi+mg6IKE4kRL5kwChBgvpK1gj9Z4T+nwmPMsqh9hlWMI2S08233C+QoMXkqaqT0aZ9EFl
	8LXU2jlb2l4HclY8gb0zl6s=
X-Received: by 2002:a05:7300:6c2b:b0:384:df31:69fd with SMTP id 5a478bee46e88-389f6343d26mr5160893eec.14.1797168231172;
        Sun, 13 Dec 2026 05:23:51 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm17745257eec.5.2026.12.13.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:23:50 -0800 (PST)
Date: Sun, 13 Dec 2026 21:23:43 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: =?utf-8?B?44OE44OQ44Kt?= <tsubakui39@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
Message-ID: <ax6a0ngjf6o-lwEd@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
 <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>

On 26/12/13 08:58PM, ツバキ wrote:
> Hi Mingyou,
> 
> Thanks for the review. I've seen others contribute without using their
> real names, and "tsubaki39" is what I go by publicly. Does that work,
> or would you still prefer a real name in v2?

Yes, the kernel community doesn't accept anonymous or handle-based
contributions -- the Signed-off-by tag needs to use a standard personal name.

Also, please avoid top-posting on the mailing list.
