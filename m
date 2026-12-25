Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203877;
	b=TE+GU3gUhEzpfJuEqliV95yEfP8PXO7Y33qVb7lkgo4XO1zIO0nPuXzjP4MonbgKAK9E
	 8e0hBHqiVUc3LV2RBqyE5+NQbRb/xntLkNVH7pW2pmQI0PqtZiNPBk7Dkuujc8J363Foa
	 5H/XLAw2VevajA5fPUbKjwB1xnOT62gSf2DzWIvM0TXq4Vu+U3TS1xLaibJSihC7W8TrK
	 CE+D98aWAo2v+V3rPwq1EMmGJQ5haGp56HKrx0PohdKBTxh6E/tVA14WK9BVSWFd2t2Jt
	 vFYJ4dhP4AzwwIvJ/EuRhHk9n+97jAtiuXZA0C3B8utJoqO6fxlvUwKsQdXwOy48oPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=av4ilhGO7MaIjflBRCjNZtzDB7KKLlnK4WaNs0FLnJU=;
	b=z/Zm6nYfla9wtCu8ONPQTMB+VqVWROwcwbXWfUL4dz7SKMYFOQQbR6k1vHEhmGoolFSd
	 Bo3XXGHyHy85JdJegC5b/o2CmXlwxjNC92PSBMifJKEbQ5br3i+73azijf3S9fzeLOlSg
	 DjCpHwivqbdf3Cyc/InhTtdSunAQHTuvUQaiVzZyx1GaRewdwGNyl+EsNThaKmBoAZFpq
	 JsR6k+aBxzOXbY/QrJOGXNWVtgI4Xj1HlI3RHnf6KAASZ9rgUz0W6ZBJMZiwS9M63roMv
	 sKnBKm2CF8WYol/aY/FQ9DVhLnW5ghKeJhZN0wcGuKRQUPuQI3xCitb0+AMy9AOLTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5bvN6ag;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB3A606A31F
	for <linux-hwmon@vger.kernel.org>; Fri, 25 Dec 2026 13:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5bvN6ag
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so26222965e9.2
        for <linux-hwmon@vger.kernel.org>; Fri, 25 Dec 2026 05:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203876; x=1798808676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=av4ilhGO7MaIjflBRCjNZtzDB7KKLlnK4WaNs0FLnJU=;
        b=X5bvN6agczXeLvyoBPwMcV63AIc+RAGErJKm1Ppofv4E4f1Qn99R5hSRWaMQ+bJ8qA
         4gcgghUH4wYMlBgSAZ+vV3pQ5hq491ecFb8qJuLSVxTxRfU/8ALhz8cDyg7sXZbaGLxk
         zCIliasO2UswAtzMjGIDCBX7bVKgi4OagBbi6GEEZBMVI9zDBnIFfn/HbTRdr6CPzh7c
         I47FKFUp5AkiatWMSi5ZS5LHQsO1heif2StaQXhQ1I5LOrfGCWRr7zjgxaKmMgrIYg1n
         iBKFCA62Cr2BI36S4jqZXIlyktC4CsQ7mjMYcyGv/2FK2Np+ueQf6pyZWxWr6vi58064
         awUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203876; x=1798808676;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=av4ilhGO7MaIjflBRCjNZtzDB7KKLlnK4WaNs0FLnJU=;
        b=SLpSuOt46kRfIK1b7H72eK+vlSufACF5akMuaO63gLgmUq8rkmhFAw5lgwmEHJzPtS
         fzFhSjr4hdMfcbZ0gzPN37RIHcmA5RQq31Ia9Ps217L3a99PC14Qt7mX7q9cImy+WFFG
         2fhnesVXd0SJj+3ZFMVdi7kD0P9pocVwziDbav20oU7+X5rJkFUhkibTysTfflfoO4e6
         j5q/4JbFg1kvMsFiYduwcQqYomVdvSJ5UURrSxSbOGkKUResfhkCOKy/+OA6MFHvJ4tH
         5OIkr0pqhx21bVnwMa+CguxftAHKllfGUS2l9nvtaPXnIf9c7mtLfrbw+9cYKux792kq
         zF3Q==
X-Forwarded-Encrypted: i=1; AL+hErGuaAIQ53h4yRuYP0zLXVS2am3QmMZtcoKdjGje821xaTsyakkTPfAGSuxvObuSa9NAqyRhVhUKQ/VVgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENobcRdvOQQ8mgkmLq/yDd64BRn6Ydpf2gPr8X0tVnJ4KxsMuh
	AZyOfPMS5spfJcbHOAwuAqEKi2RMIZWHKo8u8uMWvx2BM1sNzdTFlaG+
X-Gm-Gg: AZFdTZcolZvj6FL8y8bUCrY+ifa0I1p4+vdsQ5ckQMyVxNbbb9iURpiklCcl4+NVLg7
	COAfiVv56g5jbpAsor9jB5l4N8k8Ub1jrZedh9V0MaFxzxJlq8AVCbJZDNWJYxewp1k80kg6vy+
	WqTHTwGTIFSLB5IoaRPKYSOaEgynNREyCvAHVVHzis6ygeNxqhAX36imxzVOi6fyhlakcUXCod6
	NTD064tHErG4xJ+wVJvv9dcLnlmywAhYTjbuBI1jK0QovnAWKTcRigM6JlVX6qcqx6fjBNOETra
	vtDn9gkCEbIBWUHEU28G5wG4Xp7tQ/l3pHmR/mG2WXlUSqVy/6XUBYCo0yOSqmnXKZ2P8KHObpR
	/kzto2fXDGr1BgJFRxXSjAESCIIOfr7T7UiLoIEgcvObUlV7xgukwcRhzjw05TliL9C6TgHMNDy
	LgWmHv6vAlPQSOorytoSQmDXDLfdp0NaOFGq0L9vjenN3a8iw1kd5npkGRN27YR7iP2Oi3Q9Q7X
	DUlQNvdciKsCadyQDxClni9TRBZBj4AqcXwh3e+JMNpP49e+ueaGCIDCLFmr7fP9Rctg/G6wv2w
	JD+S25TmLccdHs1AE93EZ5zgWLtWobtD5vXvzaCE5q3ZrQQeKAZZCU4=
X-Received: by 2002:a05:600c:a00c:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdcf8b88bfmr197270845e9.27.1798203875465;
        Fri, 25 Dec 2026 05:04:35 -0800 (PST)
Received: from CachyOS ([85.153.238.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm439982565e9.1.2026.12.25.05.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:04:35 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: andreas@kemnade.info
Cc: linux@roeck-us.net,
	yi1.lai@intel.com,
	lkp@intel.com,
	oe-lkp@lists.linux.dev,
	michielvanbeers@gmail.com,
	pmazzini@gmail.com,
	git@hrdl.eu,
	antoine@ayakael.net,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: Add consumer interface
Date: Fri, 25 Dec 2026 16:04:16 +0300
Message-ID: <20261225130416.509600-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225160117.6ef938ba-lkp@intel.com>
References: <20261218-hwmon-readout-v1-1-8d4cdeb2c2d1@kemnade.info> <20261225160117.6ef938ba-lkp@intel.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Andreas,

On Fri, 25 Dec 2026 16:17:18 +0800, kernel test robot wrote:
> kernel test robot noticed "BUG:KASAN:slab-use-after-free_in_mutex_lock" on:
[...]
>  hwmon_device_unregister (linux/mutex.h:253 hwmon/hwmon.c:1299)
>  coretemp_cpu_offline (hwmon/coretemp.c:784) coretemp
[...]
> Freed by task 1370:
[...]
>  kfree (linux/kasan.h:239 slub.c:2780 slub.c:6637 slub.c:6930)
>  device_release (base/core.c:2640)
>  kobject_cleanup (kobject.c:689)
>  hwmon_device_unregister (hwmon/hwmon.c:1288)

The new block at the end of hwmon_device_unregister() takes
hwdev->lock after device_unregister(). If nothing else holds a
reference to the hwmon device, device_unregister() drops the last
one, hwmon_dev_release() frees hwdev, and the following
guard(mutex)(&hwdev->lock) uses freed memory. The "Freed by" trace
above is that path.

coretemp hits it when the last housekeeping CPU of a die goes offline
(and on module unload), but it is not specific to coretemp: any driver
that reaches hwmon_device_unregister(), including devm users via
devm_hwmon_release(), can hit it if the device is freed before the
mutex is released.

Taking a reference for the duration fixes it for me, e.g.:

	get_device(dev);
	if (likely(sscanf(dev_name(dev), HWMON_ID_FORMAT, &id) == 1)) {
		device_unregister(dev);
		...
	}

	scoped_guard(mutex, &hwdev->lock)
		hwdev->chip = NULL;
	put_device(dev);

I reproduced this in a two-socket QEMU guest with KASAN by taking the
CPUs of the second socket offline, and by reloading the module. QEMU
has no thermal MSRs, so I used a coretemp build changed to return
fixed readings. The KASAN reports are gone with the change above.

Clearing hwdev->chip before device_unregister() looks simpler, but
the thermal zone callbacks and pec_store() still dereference
hwdev->chip until the zones and the pec attribute are removed inside
device_unregister().

Thanks,
Asaf
