Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400367;
	b=LayEu8pKGxHfBWD3ScXl/iXXPaO5XM5hJH74XMTHkeitBrYrIjKaFLwoQZ9kSRSJb9WQ
	 SsSkImWrJAKIxlAwAd8kKq9Y0pmNU/bFsVI1ujTYd5m6WQCUfLB4hUQeknE4AaqU2NB12
	 IG+JpRt6E5TKEmuX+B/pYZgeOrgDPot8x67ZVs5R6MQXP4sqd7KaDAvFXKnLkWssX3pjL
	 FLI6+eXV0DvjQiFch8AfhGqPs8GZT0Ckt9M9eP4DaYQO2hK5T0EJEQtfyHxqSMa0C8oeO
	 kVzYm70U6Wf9woHPkGQePVmCwFL7XDMvsfzbE6XvD9s7mbV0AjLakoMg3hx2ZaSDIvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=8QxHwxI8GMDI+BJyVE0BxnW9BkwnAwGZDkcsatcX8zc=;
	b=j7+MIif/1XzgGmCvtfbV0JWzOLCtdrYTJTVlMBh7CskRqIAttaiNRZ8RhQ9TlUcJb6sC
	 iVrTPmfLfrr/d5CFqcKrlcbqCNN2Fj+kK44Kj7yNEpwiI2m8TpcAI0kPLnncYqgvOeUug
	 WNPmdZ3/NPHcX0BbEgFj8YdwGM8QiDgOmmhLu3yIkFi6/zkyLi6bpeC7cr5i/HJ046jTM
	 HIOnPHztifMMv5fgg+zrfHwWPGHi0/JljWVvQ1l9z8Hg1cPp70+J0TH3uDp0vxzBKcevt
	 HZmFPpyzBjfFXJyXFpqBeHTd7UoM0yS89tgcv7TnKlULHExMM9SULAy7ocN+1327TUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rN6YHcoy;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23671606A32C
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 16:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23671606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rN6YHcoy
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so3583795ad.0
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 08:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400366; x=1797005166; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8QxHwxI8GMDI+BJyVE0BxnW9BkwnAwGZDkcsatcX8zc=;
        b=rN6YHcoyGYGc9NqRA2udhVFqIubOWzUPSKloWGCfMBqm5D4MfGpDxZeespSo1CkMnq
         G3nJMAmTtB9Tr7B35I6bEHF+gWsnxE8yhoiDq5b4Li6WvZjwdcV7sORJwrLpFOKOc2cK
         vL5/j2bT2FkSGuYSSAmLNGD3LrJZTYupgJ0qd1J0idsdNozVs+dug5EQ0Ei/sXPgWW4R
         Zy9mp+VmebzWdsKpU3lDSsTwipk3NTkKK8DUNZil4XoILHRCIRJAApNfXwRauHisa8Q7
         IG6P1d0P8EUa06UmwyMznnwOPNJbN7UxfJqZBQrOCxuIy56JW7+8f4ZdfIB0sj6rFrhU
         0W+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400366; x=1797005166;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QxHwxI8GMDI+BJyVE0BxnW9BkwnAwGZDkcsatcX8zc=;
        b=MD9H7m5ZuTGBeBdPLW3CgAEWnFsqXDW7NiFZdf4SF2AVYaB7g9Jk8NqYMgKu6vh1S9
         b4T08UbuRPiGxl6X9YYHUx/xDYYv91JNETa6GIfoohqYBIQe064rtkW8nMxAe9JZRKox
         abmalJbmeHiDwCtAF/boFoKFYskkyS+Qe2v/zkzcOPoks+A7NAQxmRiXPTM02Mln1a9I
         u5cspe3ThTmJvgkICS7oAtPy+JqWwTXTxDokyfliLMBwbhoVZeGy4KZerZQMlvDv59fw
         qxt9H2JTCRmyL1IO39MFQipPNkag4Xnt8JVxHtYw/kLuFA7k/m8EItLXMo9YYy7tYePK
         vmwg==
X-Forwarded-Encrypted: i=1; AL+hErHDrckwxSSCaE5pfkffzl+xV0nTPMf43I9OhuW7XlP2nGgKNb3qZ9Z0Z2RsaM2QCFblFIxHk0JWqNCHkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGxFHDmNBZaPTdf5QeMwkgimLVpDBlb3UXZJ4EsZYAcwIBT+Je
	wJEIqMwQM6ymDpzp4Yg5K+igqEgGf2PTh4cT0Wypxr/Oz2e4ciRQaVyV
X-Gm-Gg: AZFdTZe5uP5Qmxa7Fwd5t0Uq4ItG3r5u86jXLZKDgmld4Y7IydrcjUHtmgz4YkNhdzS
	98CT1JfZaAMJXD1eXiTnw9WrDt37WB0YyibM4Ew9KErYqBcXsJQqqSlm8BpZbjlN3RtPgimeqdw
	9kyI+aXByKlpIHwoKEJ53pLmpJopNVTNpuIsPrt5+Rcqt/b92Z1DoG2yxX58Yie016hIUWsWlSw
	YPyCdZLo8RGU4W2iLuomlYeD3oNdJA6n4eIDWSoU8d9uX0stgW1uqBz4XYaZdCgZCiOC3bt5LrD
	ODueTN4f9oOf7cBbtJ0bAmQgz/OT/g3XzGLpAyrymp26UGBqc9hbm9PJl0QUJHcxfHMQu7lSBbU
	nbQRvmEDyPcw1ORLVR5VWRdQZakedzt3mGyLI6e2FdY5s908zwjLd4N1QRpqRpjzQtQnambTQGa
	WgbgzzzkdV1eNifbq6vInk6ZvFk00FRteh1n6ePaoUmJvQGg5PcCeycsX0T8kzv9nHfVVppodew
	aj/artkfODqplbC5wJcp5ZUPbRf78bsVb6tQ8zy033upCpVR4eI2CQi3PA9AAm3WrQLkiON3BVl
	bzCsxRWPV2bvTGqUFVUKLhi4ORKgOWG+19SLmIarDI8GC5nvcZlLFKjcIKgVNsfTe00aWTVWKi2
	r+P8SZkOja9oWRk8m9NXJiuHF0a2xCULSEfoq5wkQeAEav3s/xDN+ltgn5sGZxdM=
X-Received: by 2002:a17:902:f541:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f1b9ffd350mr23169485ad.8.1796400366413;
        Fri, 04 Dec 2026 08:06:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm14962405ad.60.2026.12.04.08.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:06:06 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 03:04:42 +1100
Message-Id: <179640028245.321593.15348754128136494597.b4-reply@b4>
To: =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Cc: bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 linux@roeck-us.net, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204155342.59512-1-asafbertizlioglu@gmail.com>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <20261204155342.59512-1-asafbertizlioglu@gmail.com>
X-Mailer: b4 0.16.0

Hi Asaf,

On Fri, 04 Dec 2026 18:53:42 +0300 Asaf Nuri Bertizlioğlu wrote:

> Could you share the QEMU command line you used?

I used TCG instead of KVM, and setcpuid= to force the dtherm flag.
Something like this:

  qemu-system-x86_64 -accel tcg -m 512 -nographic -cpu Haswell \
    -smp 1,sockets=2,cores=2,maxcpus=4 \
    -device Haswell-x86_64-cpu,socket-id=1,core-id=0,thread-id=0 \
    -device Haswell-x86_64-cpu,socket-id=1,core-id=1,thread-id=0 \
    -kernel bzImage -initrd initramfs.cpio \
    -append "console=ttyS0 setcpuid=dtherm,pts"

> I also could not get an uneven count from QEMU.

Yeah, KVM hides it. The kernel also counts the not-present CPUs when it
detects a hypervisor, see acpi_is_processor_usable(). It doesn't detect
TCG as one, so they're skipped like on bare metal.

> Have you seen that happen, with "Adding Core N failed" from the
> unpatched driver, on real hardware or in a VM?

Only in QEMU so far. But some dual-socket boards can disable cores on
each CPU separately in the BIOS, so it should be possible on real
hardware too.

> It would help to state the exact condition in the commit message.

Makes sense to me. I'll do that in v2.

Thanks,
Aveline Noir
