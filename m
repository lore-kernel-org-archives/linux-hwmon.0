Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798492496;
	b=TjMMukB4tHrkzyJIUGVf5HHK5RvvW9gn09Ofx+5m3w+Ef4Yq2aw1OFU2kfgvsGTsj5Xv
	 pl2yPvZJ8llRbkw3p9gg2/qeqLv7lj/TRA3k7K/EB4VA8C9IjuZSQWZ2he4dEfUiAX0ej
	 /JoJbQ1z9jw5gcwlvbl8SS4kWMdTDxdFlmYkcvVs8QmbxZRODfTHPkoyJAp7UNyODSr8x
	 sFGV9x+wa/lgu1EPQLkeDbR0YTTmge+OxeIDR4/l1USwrzcwSOtNxyzS1GCefxm5LjiW8
	 G77bxn/Jjqim9Qce543WSwcPDC485zsJRBrwJaN98I6/bYfLGmn8iM/Vza3qTQPx7mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
	b=22Pq6HoG8jLghHfmp7nc7+0zhZDhGpgwuXSrKNGeB4hE5cTubnpQSdvHVs8UPjvU5BLb
	 WX7sTZtmerVXkstoc+HmqPgVfkI3YYVDQ3I/o7SRdX76DE3JTUFSYpiY0WYYoUD2N8NtB
	 wygoEMqFctxGaAECO1KkntPviTJkBirFyBGQqvV6DRptnoGUzfvcfQxv7MifpU6bvJNG5
	 0m2WiGjA3wJRuB0ZD6LJdHszjIGTnFifRp76wdPC5M3CpcujQvHDHfoSSK82icwNJmJPJ
	 tTEI9v2yyjIMqihxtr79C482RiqxXv2vm+R32QWaDlqoVRTPxFiKNeCdGvRDXaaxI8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah;
	arc=fail smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D627606A683
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 21:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D627606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndMfEqah
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so3420736c88.0
        for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 13:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798492495; cv=none;
        d=google.com; s=arc-20260327;
        b=UWx3LO3Lvw+S4eXqQeBg4JL86GVYyvbaAb+3vdPxux168ZYYs/Unt7F7WTejZO5SQ6
         Bysfn/QwAMHRsw0md6zDxJXNiQmk+mcUdHJrqt3AuW1UDcCLk0ebV7Yl/LvmVpGnilwL
         0aZfw6/aw5InJDTv4zb2Kyob93TfP0AVyqE48RRczV12XaZfEpf4NWvFv+zcYgXgmW+W
         N0QbhhIbJ624quchzUXTI4LJjabdYJ/WxP43/E2ZUmh5ejBq0+bQWFOJTVD+VBGS7B7w
         Y/b2JlYq6x7Kx/mtc65SUjOznCwWoqfROxNBcMHlwjUdGNLLmsV4fnsXJxdsaKLS6duZ
         PWtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        fh=DQcn+urvl8LE3ghvwWtXMpLwPKniU619vMOQ9ChSMZc=;
        b=K/rDbwMc+553f8DZDSmE+Af1tXMzqEAePpEWGmpN299Y1IMRp1YlB9rFtphdCdSUYL
         Tw1PundW8WGJjL99vsk3t/96XVfG7MRCJPUJ7MZrXnAnluSaNqbMsU2eZpGkgj+TjUVd
         kUqUdlNp5QtcHSYHhUrJzspEOssuTO+qXc1qygJS0WjdNgc8ICjlN32mkU4iqRmyt5wg
         6yeTPuM1Y2GbKoKNBuY6lAjSI+AGYtIAf7eAk+t+qBxNd9WxkLPtQ59mSulX5lrxhB6f
         SHzS5LkWiJfD9/d0/22Fs92cCdS7zupquKV+296XnPhwDEE0vCuTVeDbhu4yduX1DreU
         UTDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492495; x=1799097295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=ndMfEqahkKIkE0ISOgMwpgdneJYkDv1BxPyKwpD2pmymabLZ2DPjH+ZE59NVXzvNea
         t9JhHT2dbBXIgwXlyvpl5JuSy3fBA086PAdHgOOAyiPNFokv2TMAV4MrglX7S3MmpKXi
         2o9gcDBOs/cThD/WWr3NB9no69mTvLa++t0ffcgDhUeiD88lJsMb/pVUeXYtRk5VB702
         DqhROnsPlcArcZ05fTfWSjy/3UqNAv/iGyNmFhBlvFa3zS6Hm/rjz4z2toGr3yjdJe2C
         aW2a4dWGLyG0wcuYIzPIX3XM+8oUGXxLkcMFS7oaM+xIJwuu5NV1K/oQk3ixCiAbNOFS
         D+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492495; x=1799097295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PHWVGD2/3v/R5oFDMlnZGqL37VEKSO/pMF2q5gw0eMM=;
        b=1fyjwQbLy0YAv4/QE0qmqAPngdp35RB8ZR3aCHmBOpBmZj8bOE7+/2wOc8sT8cafBj
         ssK2NBRMS7DjX/k5QfQVkIVDIYs4Ti4g6FBDNz8m53DJEriV9tT7im3YLo/H/0zZqS3j
         vgp09UCGJmj6EGverqelSzlYP8/bIHhAyJlw9bsGvT/Ublvd46gj8wkdkhqmOl39+chJ
         TQm5F0M3BMAcQ6bGfXqY44nnSDZRr28FhuRN1pBk0kiG44LzCdcU9JtG7AN48UaaGGR3
         2EowtveT2KLloIO+eiD+wl7qxfen6XOMpHPf77TWrm32pqz7cgm9/pII4fxktlDOZrJ8
         8Rtg==
X-Forwarded-Encrypted: i=1; AL+hErGqrs0AxitzXcchgZsyd84dtsNl8+Yj2SNea9++JJQkd5t7ciaWNrSKP61wNHUyWiwAK6gVMJ0Pjqpabg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHC+5Au9FTnky1xh5GNjeWc9M7Xcf7PpvRIxasPkh65ooZxuff6
	z0u+5ZbKtywnK4HG1dqad+MiO0MriCRykrwHziPOgqgKhP0JKTSWsqLYHD7+ZTuZcTxd/4SYtr4
	o1+8lYhOzq0S5nfeydPNUWDCdcu6AfFw=
X-Gm-Gg: AZFdTZcjjyvA6YNbKij8MiD9OX5/PBvU29Qbc2r2WOJDyg9ZvaY4W63mFE11PEu7y5e
	Ev2Ka3GDdzdI89GIanmAEvEGwTaXzFSEuiP1gUBJ93OhDNNrhUVgqq/i2blORHst+IU/yUAXOJr
	emfeemQ1C3w6fOZHSwSfYGUYqPVuwx9ac/oAOwGI7YQDbrroACaQw5nRWu53HPnFeXjA69Hagp2
	GxMJ6CpZczURZ1YvfNgc9RHPWi1SBVkm88Uzp8Ypgc+uU1g+uoQKR8eS9/toauwYmPAGvAaN9WO
	hwlnJdeBwXCtI713hgEFTD6DeQRi9mlk3CJ/P48dJLmC/DG3uVXd+EswhdaLtcA0Ovxm1PBSgRc
	U89ETceeVyNim6Kkvf0uan2rNBdPPsJgMpr19GjJ0wnI4oO/MKQKc7Gy/KuKNfk06LnfZH8c0pT
	gFN/DCUgvRoodoNPDn
X-Received: by 2002:a05:701b:4507:10b0:1d3:2ab2:25c with SMTP id
 a92af1059eb24-1d32ab2060fmr11297850c88.32.1798492495287; Mon, 28 Dec 2026
 13:14:55 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com> <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
In-Reply-To: <bc42878a-204c-40b7-a191-7e8169ae185c@gmx.de>
From: =?UTF-8?B?UGlvdHIgQmXFm2th?= <piotr.beska.dev@gmail.com>
Date: Mon, 28 Dec 2026 22:14:42 +0100
X-Gm-Features: Aa3M54pWpxeQGt58FNXAkRIhnPs4cglIwjtJIUnbGGev8VEiSf2RprrNQYcbkI8
Message-ID: <CACcsy5xg4NwmOmasQTwyD_iBe-WGMmvHct0KJfDhgqr0rCZ2-w@mail.gmail.com>
Subject: Re: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD X870/X870E
To: Armin Wolf <W_Armin@gmx.de>
Cc: andi.shyti@kernel.org, jdelvare@suse.com, linux-i2c@vger.kernel.org, 
	linux@roeck-us.net, matthew.bettencourt@gmail.com, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com, linux-hwmon@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Armin,

thanks for looking at this.

> IMHO the whole ACPI mutex idea is _very_ fragile, as the scope and name of
> those mutexes should be considered implementation-specific, as they might
> change even between BIOS versions.

Agreed, nothing guarantees those names. But:

- They have been stable so far. \M408 plus \M409/\M410 with the same
  argument counts are in all 134 public dumps that carry this CPM
  library (several vendors, AM4 to AM5, several years), and unchanged
  between the two ASUS X870E Extreme BIOS versions I compared (1605,
  1715).
- If a future BIOS renames them, the check fails and piix4 behaves
  exactly as it does today. Nothing gets worse; that board just doesn't
  get the protection.

For v2 I'm also going to narrow it down to the boards that actually
have the problem. The DISCUSB4 code only shows up with an ASMedia
ASM4242 USB4 controller:

- loaded on X870/X870E, ASUS ROG Strix B850-E, Gigabyte B650E AORUS PRO
  X USB4 and ASUS Pro WS WRX90E-SAGE SE (boot logs);
- absent on boards without USB4;
- absent on X670E boards with Intel JHL8540 USB4, which use a different
  CPM table (CPMTBASL) whose power methods don't touch the SMBus at all
  (decompiled from the ASUS Crosshair X670E Hero BIOS).

So v2 only takes the mutex when \_SB.M625 (CpmSendDUSB4Command, part
of the DISCUSB4 code) is present as well. Every other AMD system stays
untouched.

> AFAIK this issue should also exist on Windows when 3rd party system monitoring
> tools are being used. Can you contact the manufacturer of your device and ask
> if they can try to fix this with a BIOS update?

On Windows the same race should be possible, but much less likely:
monitoring tools poll at runtime and usually pause around suspend,
while on Linux spd5118 touches MR11 in exactly the suspend window in
which _PS0 runs (8 of 12 cycles here). That may be why it went
unnoticed.

I'll report it to ASRock and AMD. The same CPM library already has an
SMBus routine that waits for the bus to be free (M47A,
CpmSmbusExecutor); the GPIO expander path just doesn't use it. Still,
boards in the field will keep running current BIOSes for years.

> That being said, i suspect that the vendor has a secondary firmware interface
> for performing SMBus transactions. Can you share the output of acpidump?

Here it is (BIOS 4.70, xz-compressed acpidump output):

  https://drive.google.com/file/d/1oFgTVE28QhprWTVuVTY1jywp4vQLvBw5/view?usp=sharing

I went through it again. The only WMI device is \AOD (PNP0C14, from
AMD's "AOD" SSDT, method GUID 95F20B61-3D44-41F8-87E1-03CBF94C4E8F).
Its methods mostly return buffers prepared by the firmware; one of them
(AM05) is a generic SMI mailbox that writes to port 0xB2, and the
tables don't show what SMM does with it. No WMI method or _DSM reaches
the CPM SMBus helpers (M409/M410/M47A) or \M408, and there are no
static SMBus or GenericSerialBus regions.

So the only AML touching the SMBus is CPM's CpmRead/WriteSmbusByte,
reached from power management: GPP8 _PS0/_PS3 (DISCUSB4) and, as a
code path, PWRS._ON/_OFF of the chipset (GPP7) downstream devices via
M4F1. In my traces (30 suspend cycles) every firmware access came from
GPP8.

Thanks,
Piotr
