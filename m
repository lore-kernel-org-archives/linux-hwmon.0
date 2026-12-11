Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027575;
	b=S4QBXMOAkpGOfSt5dNBhWW7vWGO1CezB1/D3JuWNZe40hu9E2i0r8+hzbkyHT5smdmTY
	 vPhpWWaAhgex5It2w1MUnuzf5IgNXPn5qTmm4xaf3jl+nNuFxo2KTvP8aNEWlwHZNACvO
	 gVLhWNp44ruV7lHt7Y49yc4pjgb694u+aoL5V9Qa9qS+sA5gjmmT8nC3Yhyl92yfi/Ny3
	 T2kB0bF5EzMrpeRNv0nPIxiZTlXp8VNam3UXTZdNt7XF6N1wLf1a3WQarMEYr4RMX7Hhd
	 5NjYOPJfSvNc0mdWnZGVwKKXIzPJe3204iS4ozPdaheRKJfegTPrHZOicETa+pzyCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027575;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding;
	bh=V2jRHtVXQw3/kOwtFABFZ5mE9Yy6RitUBNncAQueA6A=;
	b=GFXGr06siNM0b+npEDP58r7Z9NoJ/qafpe9GpL8jviC9dN/VkIk6KpEBLTAw38/oPd4m
	 dvjdQz9M/i2f05xqGRHFZW9Mv+vwxcfhEqkXutBCz3oPuBpW6RQ5VWzoFl+Dt9duITVYV
	 iCpydqO13iryhPJmOOacNkDN8/lSysLn40SEiYF2+FsolIBMn/H2J/fmz9z1+uy4OaWWI
	 Tc9Fhzga4dEBctf8gG5Q6cQMxOpVm2i0zDCfkW15DU94FqC2VjXZdyaBGue1xLn9M+GKK
	 VPNvOhjgJzAe34zP1Ceo0KdBoqaU/zHnyw3AkzbEekIc7KqOAo4dKhv1Jfm30TCROYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b="kMBH/WYE";
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9462606A31A;
	Fri, 11 Dec 2026 22:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9462606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=kMBH/WYE
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 66A94FC2C8;
	Fri, 11 Dec 2026 22:19:32 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Q5UBsGgc2Pl; Fri, 11 Dec 2026 22:19:30 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 43517FC227
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797027570;
	bh=V2jRHtVXQw3/kOwtFABFZ5mE9Yy6RitUBNncAQueA6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kMBH/WYE4t96d2+pGwzj8e6EXSpwB2LxVqZKinF3/ZZepICQt6H2JBbkmIR1IdxFz
	 naMUE0Us7nzif/zE6Ek6RbCDJfYOe+MTmeB1/zt659616fG1XH712lOg8cSFFKG2zY
	 y1T1u0jA1+pmd3mHr5qW3g4IYZ7JVGyP0FdWjV9fea6zNMINtu3J/zzUSiK791u3Bz
	 H/bB5qGxD6YBj1FVO/X7h9T69I34ny9J3/1ZLcuLFH1MHgcSzZgLHGPpGtzsrol5r5
	 EUlCUE13YkqCYh5zMnreCyK6Mu6I8Zir/+d4fxJZS9uY1LWWIt6srr2aDqejXJ+wbB
	 1EeAzMK1AqdBg==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: =?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>
Cc: Denis Yakovlev <mfthesun@vivaldi.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 01:19:27 +0300
Message-ID: <20261211221927.111452-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net> <20261211201436.79072-1-mfthesun@vivaldi.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Hi Eren,

Thank you again for pointing out the overlap and for adding Fuwei.

I have read and tested Fuwei's v5 series on DRA-XX. The test module used
only compatibility adjustments for the older Ubuntu 7.0 WMI length APIs;
the profile implementation was unchanged for these tests:

- GTUB/STUB registration succeeded with balanced and performance choices;
- balanced and performance reads/writes worked;
- battery, Fn Lock, and Huawei WMI input worked;
- Fn+P switched balanced -> performance -> balanced;
- performance was preserved across s2idle suspend/resume.

Fuwei, I also found one robustness issue. With a separate instrumented
test module I forced firmware mode 3. The DRA-XX EC accepted it and a
subsequent read returned 3. After reloading the module, v5's initial
profile read failed with -ENODATA and platform_profile was not
registered.

This is a non-NVIDIA model, so the test does not show that mode 3 is used
during normal Fn+P operation. Nevertheless, accepting 3 as performance,
or otherwise handling it without losing profile registration, would make
the implementation more robust.

I have now dropped my patch 5 from the upcoming v3. If your series lands
first, I will rebase my remaining patches onto its WMI bus and reply
interface changes.

Regarding \GFNS, the DRA-XX restriction in my patch is intended only to
avoid overlapping with honor-fmi on FMI-XX; it is not meant to imply
that the interface is HONOR-specific. Your MateBook 16 result is useful
in that regard.

I have also fixed the Sashiko finding where a transient -EAGAIN during
probing could permanently hide a working fan channel. The channel now
remains registered when probing returns -EAGAIN, allowing later reads to
succeed.

The current patch remains DRA-XX-only to avoid the FMI-XX conflict, but
I agree that the final location should be settled with Guenter and Ilpo
so that we can consolidate the implementations. Guidance on whether it
should stay in huawei-wmi or move to drivers/hwmon/ or honor-fmi would be
welcome.

A MateBook 16 test would be very useful; thank you for offering.

Thanks,
Denis
