Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667320;
	b=AiDibGi3jyUPzp7maDVh63TSt0obdoKcK2MhQIhUxIt3T6LX8X/GwmrEFcNrpMb9gXdz
	 HGNO/2QRrvdBw67jzX8n5NXy0e0cFVqOgHosimXXcHgiiihXOH5OBddzEI12dSzU7uIW0
	 9XfqmwdBGLkOk2fygZspbpl6ewtJSlf7u03RKQeG96qE0GoAE/8dMTXInSqx+zS/8FrYm
	 RQ48WxwMW24ZjI/MwYs4wc+ouANiiLm790cq09zciMLrTzKACz3/GkFpczh8QqFx5g77H
	 DY9zf4PbeFwlBPmoFlgFgiTmrTwzYQt6Fc9+00BZ0iaIEA10t92AlBEKZ/vpDDm/BjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667320;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
	b=eWXAlWjKKtcwRCQh0lpCb9lwB5e7ILcjKwJiyJ9zkExf9zGCQLVlFcHHsWb1IMGyi6/z
	 y+22cUJ3OFZX3purHX9a7anIGPFkWNqDMiF71cHPSml2cjuK1nWTehbc+tsVUFgSQ6Ofe
	 uPub1vbhC3oPUBOx8Ji2Uobp18fgzYrFQh26g+JtHijI7cCn/IeXaep7WTRvoEmUkQHw5
	 S8p4jYA1AwEhWpRZ5LYfPKaxJyrx+WX7uQWD17qr/4cJ9qAJV029ZvUeoKkc9Dww26Wy1
	 ZovdFdkGzaNifz3w115pi5Zy23ow7dx2HzPsD+aiXZLYSoh1qA8LrqKS1mRu50fkOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LjSVrP9M;
	arc=none smtp.remote-ip=209.85.160.226
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com [209.85.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276F2606A685
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 18:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276F2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LjSVrP9M
Received: by mail-qt1-f226.google.com with SMTP id d75a77b69052e-55e6287f7ccso7198151cf.2
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 10:15:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667319; x=1797272119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=Tj3QliwsVSfCb0lZ+FRtBPDdy8BEQ/0BePuCDktShCaOo4ilDJ9NjMOB71H4DBecqU
         unj0MZfRjZ3ejSNj6Zxt/gCMZZ+l5n57wbsuKOsfzel5GuuanWIIWOQlwbVVJJuhzs6H
         9XPzEReryjp9WsEkVd4M2lUwA2r1XcGeVSKVk4dIAeurDvX8GMmMEtqaStrEaw4brnUw
         5LnNEdAF8qmTwHQV0Xj9LNl2/qMuuqGCYkt+TATzQkll9MyeMNuqDX+RTS/EOU6i4xsI
         FJRh6eQpHoi+HKwwzXYWjVFGzcNWpyXWNos1Sem3XQGFqWp8jAtaf4tL0xuKkiMfr7Ng
         Q5bQ==
X-Forwarded-Encrypted: i=1; AL+hErE9rZuGrt8uDS5KTSuH3SpkW/TNufhU5EVW4PBSJTGqVDNr1GrXVFgcfeRTpZ5TvJ1cRs1GkjLnbQSP0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gEchJ9HFYAby9aHxt0rQAu7rFcv+0sPANp8xvcKIHNWqabz6G
	/na7oNoiCGsjYsKc7/2eDHu+3NvYLzduvcVDdViir6vLyWJoTRDn0G6XdXem9Ywt4woyJjhHVDU
	eMGEQZNH6sMAoKGva5GfyyjZLDfD8u/vTqpaevU90NN7lobvC0UW1pXhXw2P+P5FObaCQdnLGrj
	+3FvX1vWBSoK+D3K1m7cpP54Zhz0H6s5415jW7rfQxWu5PUVQjBP8ZiZKN+RCCiQO4FZBmI7Q2r
	LMLV8sk5Ck59UEcQJO1Qlo=
X-Gm-Gg: AZFdTZdnxdsMv64m4+HoooS0RYPfXzwW5iVQI0KioOnmN8dirpRqmH+a1Ay1dSPg+2q
	QiXOhvzV4z7zH5e8WaYa5j/zFiKPTyotBnnZqQussp+CHjrW5LJ+Nx2Sjd/pugTuAzWslgBlk23
	eS5t8Dvn+xqj1DPEjlfDzIJzWmZ8Pu3txJrmrEyJFPfjvLdMMI/hAVRnmnscMxwA7lO8CyJYmUv
	Qm3bAHmj0y9RVvond7xy8lZO/+lBp8px/s8w3Hqi8XC73XgBEfn0E3g9azqPBl6HBJ2lfxL1XkM
	8sSYzoDjqORUyohb2rWAWIZ+ZDZLfXWTmPRD8R9EtplmLcCM1mhOSrVUvypF9rQaJy99IJjuzmW
	Sz01PAauaqAJqPO7I1JykPkI3XxCtKdQh7yZ0IABDIGdJejjMo45MbYp3Dg7lbrFWLMnuEPh9bI
	zqgCVFdjONHLqpV64Lahh3M6PZibHcGYW6Fc0nO5xV
X-Received: by 2002:ac8:5d48:0:b0:55c:c77c:ab18 with SMTP id d75a77b69052e-55e38da25b3mr160031091cf.75.1796667318743;
        Mon, 07 Dec 2026 10:15:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-921deecf5fbsm675286d6.25.2026.12.07.10.15.18
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:15:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so3031466a91.3
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 10:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=LjSVrP9Mc8gLkdPIO1Up2VftagJgD/8aFDNYaIMcfkn9mErogieeCmoKUAknkyxiQo
         ILzyR7EoaEIsnwaVo4hkZp30tgodOStsIDvzEKm2Pl+AXdIv8jk45ClxI4mXRCq+uwMJ
         smD9LbC1sPq4NbqjlW1CIcnto9eh4Lwr4mlEo=
X-Forwarded-Encrypted: i=1; AL+hErHenc+mTJLJ13v8X1EbPzd0nrIvk5gCXL5IMNPvgAJJb7Gvc1ALM1pxSiV5d67OARCk7r/AIUL9QZS02w==@vger.kernel.org
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996399a91.0.1796667317113;
        Mon, 07 Dec 2026 10:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996358a91.0.1796667316454;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm320267a91.16.2026.12.07.10.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 3/3] hwmon: add Raspberry Pi PMIC driver
Date: Mon,  7 Dec 2026 10:15:14 -0800
Message-ID: <20261207181514.768432-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Tue, 01 Dec 2026 20:40:53 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
> 
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
> 
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>   (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
