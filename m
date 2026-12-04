Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401833;
	b=w3Y6LkrB46EgumuUkznAl8g0nYeWWnBGXtYtjBbTI3Hj9WhjzTB8u5pULl66f1jtnHv3
	 O/koSulxKE+1xHGm9LjgIIW11AbKL1pVwpKyWbymyOlTJyAacMNkfJ3+DDAX1MmTB5QUK
	 gdJd3tYMmEmPYOVW3vZ91u6LltXO+pYrE5EdfPiSlKtUqKIIFJ5rVLsIaxaMZlnkI797p
	 3Ek58HEG+AT/uDJboFOID2v5wyXvu818VUXItOPtH5lTjCrr9d4Ko17WERQG9emshjN3j
	 iXvg7zaFQCfqEnEy/DROHAGuhBB/JEAWvDLbKJaH2LhDaehVKSUNbZcPHYcGy4o24yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kS8OiivIRff484yyQiiuoOH7SYFKqScSQTwKoZtOdqA=;
	b=OVzUzoYtdT/Ijfe+DV+BJuZ8yU8u0iZ2SSxKadWOgwqvZUEDc+bLd5M0J6qEY1amd89H
	 W5EdsySb/ERbLwS9ybC96WmN1bZnsdmDpCFmUPJgolHWuWuSWV0eBLXDPrDSslkA7JKPv
	 l9gYnxFaGdpkh7yDS12NS2uVpP8ehJ+GDq356KXvQ7iRGZYTs2IJV4xYaZJWQtxdTl9xV
	 ZObx8dP0bp59dgfDTXS3W07724QUEP8PSA9MywZ5hnvzbI8GU1myhmh6nI2o7uH6IqUad
	 9q2Y8Xm+VOfIiEKspLdmp+pz/GtsAYGXVZV5CDY6oGsdPPW7E7bmpMNB0kZiBUM6jVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoOw1XZB;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75AF606A32C
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 16:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoOw1XZB
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso195919266b.2
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 08:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401831; x=1797006631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kS8OiivIRff484yyQiiuoOH7SYFKqScSQTwKoZtOdqA=;
        b=MoOw1XZBPsu8HOIzl0E9fRAybt1F34xSBYPmsceF/BJWWie0q9tSE9s5XWY0nH98Cq
         M0wnEpvWKvodCoH3MtJj6ltEtMXAQNBLjaPVHq+55v8egf2VMkafjVYnaLr6+030MbB4
         +xLngg9tal0JE4hvtvm66p24GrjgzViGXq7QZIUC2cBQD+26dZ7cGA5NPOCKgbgn831r
         EzVW71eOV63sk1LXfjs/Iyc/6qa4W980LMENO7di90pt3TgP68vh9ABSlv3hxo3h9fKf
         xuJsOqnyEjOrVgaplUPKMs9ZC0kid3a72mIGQJSeyke6C+8DgXkvF/4YT8KjJ3ccaGNM
         z37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401831; x=1797006631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kS8OiivIRff484yyQiiuoOH7SYFKqScSQTwKoZtOdqA=;
        b=tXNfpNdpihmfPvHH6laRAv78ajp11sScXvrLbko3gdECRnLpwuebKqHWo711bZgjRX
         kS+Ishng1wuPAe8AtlFMOSY7MOyEaLQhYGl8nlDoQAsDiC/OcB+LWHjwoxM+Tzcb/PXP
         adbm113DjClXfSwr2Vs9cd0S1w4vVDePdf8o1wyY+ktiX/PI1CU1RwLVb3Q48SH26Lik
         nf2nwiOs04LTcI02tWX0cDe/bPn84DD51FXB1EurhxNQKHCmNp5ayO3NWyqzvfd5AIS/
         uR6IaWZ/eTtrxwJv4Fv2M8Cq/f9TqbiJuD5w1CI/MqqplqbbZ8nUJPtw1U4p0hnTKiDq
         6hTA==
X-Forwarded-Encrypted: i=1; AL+hErEgY5Y3CCsnfmqqcWdsB009JvXPFLK/h7qDv07rr2NJoGoxNLizS9dNXWGra8YDDCsYLwNVAiNsZ+zg3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8wxg50OqDV02bLy678L0Muwg5Jja9O06Uw2xoUVBpP2Bhr5Wik
	1dVZs8DX/SAqc3pHcS92y2Lg/j5xMDN15zOzGKw8bnzg1YL7VEeZ7KyZ
X-Gm-Gg: AZFdTZeNMqoCr2UGOkbRfXM2AuykKjjpxVMcl2CC1PvgL9w1sjcQh4yVOOJurEao9M3
	4myKJmIAJT7/2byJPJYzdNz4oow9lo4CyMalDjjZCnAev2LiFau4PfGEzYsIFF+/26dA5ewab56
	6ofzdWpRLH1lSF6jPx3lhsHcQw1+pjcmpMvvy5YwAyivn8t6zKADV8eSBYjMgwFbKvFG4KdktUq
	+r/lzixER1DK+N/0PwTuA5P6xqwD3YK0f9xSrs4C+PzecvxFhvl9ybeK+wtr17ALiny6h9rdrXb
	nyk+z+cF7WJGYF48K+XWU6hZbIr6fns1rurXTTpPQ8KgnHt1XFyQk682zSOyzTRPhyoEzwtml3S
	WdAb0kNVaPSFiiNIeOENIKvqrf/20iV078ig+gjHsgtur4aE7NBUCdcEYF1555LLhZMTldjG2cS
	W4CACQQmMea3lfsOXluhIEPCL6DTh8FThVUlM+SRreQlW4nkKIO1sWzV3s5mQd/O51CBZl6zmWL
	rQZO1dpbKfDEzMaG91yp5OhaFeoRp3BjvkvnbzSHBHvaBAwLkp69px7CRpBYrSTV/h6sWWp24nQ
	GzGSVldDBlBY78MbDpUc4Nv7prc1sbjjp3gBf1z/6y7dq6RjNhZp
X-Received: by 2002:a17:907:7b99:b0:c52:6163:7068 with SMTP id a640c23a62f3a-c5262542f2fmr175143466b.33.1796401830916;
        Fri, 04 Dec 2026 08:30:30 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm137802966b.43.2026.12.04.08.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:30:30 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core counts
Date: Fri,  4 Dec 2026 19:30:12 +0300
Message-ID: <20261204163014.194618-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179640028245.321593.15348754128136494597.b4-reply@b4>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com> <20261204155342.59512-1-asafbertizlioglu@gmail.com> <179640028245.321593.15348754128136494597.b4-reply@b4>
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

On Sat, Dec 05, 2026 at 03:04:42AM +1100, Aveline Noir wrote:
> Yeah, KVM hides it. The kernel also counts the not-present CPUs when it
> detects a hypervisor, see acpi_is_processor_usable(). It doesn't detect
> TCG as one, so they're skipped like on bare metal.

You are right, I missed that. My KVM guest counted the disabled MADT
entries only because it detected a hypervisor.

With your command line and a 7.3.7 guest kernel, the unpatched driver
logs "platform coretemp.1: Adding Core 2 failed" and package 1 only has
Core 0. With this patch applied, package 1 has Core 0 and Core 1, and
nothing is logged. (TCG has no real sensor, so the reads return
-ENODATA; I only checked which sensors get created.)

On an Intel Core i7-14700F (one package, 8 P-cores and 12 E-cores) the
patched driver shows all 21 temperature inputs. 30 rounds of taking an
SMT pair (cpu2/cpu3) and an E-core (cpu16) offline and back, and 20
rmmod/insmod rounds, with a loop reading all coretemp sysfs files in
the background, gave no warnings in dmesg.

I used an LLM to help set up the QEMU test and draft this reply; I ran
the tests, checked the results and reviewed the change myself.

If v2 only changes the commit message, feel free to keep these:

Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Thanks,
Asaf
