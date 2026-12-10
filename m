Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924002;
	b=wwAUBQj5+OZzPLeDEMYEAwFD7wgxLy5xLRvbWVlOgL9wJ4iNFOR42AeNV8kDoDKWN+Q9
	 hNe4zBuJrH+8F+YRyxzq9r+OlmBSyTlZGO/0QoDxujJ2sL+TzpuzffQfyr68/yM+RgOmZ
	 Tf88zruxcqFj60GbRJx3XWRLfCBpy9D5Xnsn8H1FtYyGeAfi9QIPJL1Mi8ky9c+qUYCt2
	 Qusj0HvCcWHLG5ftbhN9OgL+gEOPp5V8nTaldXot2bHBuTfMjqKTXoZ2x7tMnuXZM65OI
	 jaVfyP+NAWgBegqnQnhMsUWgN1y+CsXImh+ss9LkY6g6et7d8r4Y52tWsIv23mDxkqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a4by3Z8K/D2aFl+a0EucAtlrh+qJQ0UQlI4g+5JADSE=;
	b=AOwyFWQ+MGXcJ9QW1KRhHC9szfGsRY/7eNFKCNF5VbklP2uFphWqxVjDXsCzK0qQ9ydS
	 AIu83rqGOoU6Ifb/8+z4TPDQBO6iPWxOw+S5UOzARlcdl8aGTXWbO7UJOU1qqltcvAj/O
	 krAln4arxJ+yKmCnZQyBSQxF346PyASp+37q2DglXYYFEnDDH4H6LdIsZINw/mklNbzrg
	 69J+gIFbWNL/etKh6OBWWMAzUWU16e6wrLZa5EEIoxBaee06IFUP8Eqswv1pkZ9q6OPP4
	 fSeebyFfOR02Oase170zS338hjNbjWEUtJraysCkaOzXvPTPgCN0xZcGEWA0FmhsKSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozY3uaKE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF250606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 17:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF250606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozY3uaKE
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so14431a91.1
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 09:33:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796924001; cv=none;
        d=google.com; s=arc-20260327;
        b=chxQ0uSM+AQngGSL3+NgPjtNPRo/d9iM1J28V5Ak5hVKAvFRz4/QJ3c22yw26+5emq
         5dyyKfpKGds2TEHT2p1F1G9mEjgwP1UlsSxwtdtd01G53TQnc+meOaPRHTkxwGn8QJSY
         bNB8yU58rCviC6ll/N4ctbjj7gwzbIEONcRp7ia1OeRDCg4732c326auaOfzZ9F8YOoh
         xwTAwbJZ2E+2PqD9T/e4OZuR2vyTB0nldVuoWvWki8ErcUy/124S/eNwi3fVB38mK+z1
         IiUr/f4g02kAjKAhfcVurLeh/0ex++29pyqXJxzpSVJFEgXN7mb2HjeaxKzsjWBH69G8
         73NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a4by3Z8K/D2aFl+a0EucAtlrh+qJQ0UQlI4g+5JADSE=;
        fh=o9bGubyW5yJ26zfjYLROeP+Kw0raKBRIQ8sLaq3tKMI=;
        b=ZBIkW3r9gTLNcQ1rsaJk7Lw8tp9xwUE4CmxDsx99kNOfPUUHxbkc/7qTOwR0tLSbmP
         eVV8Vm7BeDmQpBY9vnCDc1zd3mguhbxUY6tEXlzUVvOYOD7w3/XhyGUju+u+7io7/uLx
         DrsecGYPl60gz8BzuDQJ+zHS1Omkwx/738D9ZUSXQRMG/P5OiUbpi8qzrAtJkRIG1jmr
         eleQ+KCiaW9efaej12wRWkKi5E593Sj8oY0+MuAsmrsFk2oZLzI4HiYEvcjGtotlbaeK
         hLv7azALRcF2lzeRwfU87E24FDwbEQ8LRBlJaV9a5ZGAeGITmRFR7/WKleBi7SB0f322
         4D/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924001; x=1797528801; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a4by3Z8K/D2aFl+a0EucAtlrh+qJQ0UQlI4g+5JADSE=;
        b=ozY3uaKEFRTR5l9B3AhV7kYg7qc1shUTevmYnbOhNjTmByoEPxoFPi/zGSjWNHp+1c
         y4oQbSkeNR+iRtR9xgDCF3DomY0rBzzG+jbdRgFPDoo5B8H9ZZmFUCkp3spHFl1uNuuN
         lXmgSoHvbyexfo+8ntMmB3oe51c4YzAnZftwatRa3pxT/Cpm2dgrwgIA+52CJRSN1/CK
         K9q0LNcZtbPAlJH/U55AB9LadiKA/t6gFJb5LV6g4Bnk/SCoUTZaaI2CEcK6ze/ZQ6yY
         JHE8rjFHIJDEFO3azv9SXlB9blDWu7pIAezp3ujLw5ld1/7z1I13E83Ft29VheghETaI
         2j8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924001; x=1797528801;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a4by3Z8K/D2aFl+a0EucAtlrh+qJQ0UQlI4g+5JADSE=;
        b=WSTwG+ENPx450sxbB3uxpjPkAeRmLWr1R7QbKUghfKMzQZQyFQt9yTOmn5lwORfE8W
         ptRY8Sjl0SN+11xnc3iHEYCsQHvueV5bbODJaLywD9fWUQwwbTg7KkG1WUxQuXHBmcOC
         Qr/Dxm3jtJGdRvFPTBdM98ABZqLmogXJ0mjQtSK/J5IPiD0cREE6uL+moMqh7Wy3f5DN
         whcoYirSZKPh4dmCMROgLFixjA2imoIzcQv8dWUi1zxvMxEFc1HHS5ek2O0Q/XanJ22V
         mY2fFbCf4MLDBOFLOGE+06kvZHWCfkqef8U+UAGhO+C6HVUu1vSnfHmxM/MqFMsnBuPe
         WxHg==
X-Forwarded-Encrypted: i=1; AL+hErHQ9Rrd+vkTxRrjnbnBwdEm/pm0fjG755nYUwK2v2IeHGiaXqgLxWJYxMPjxJMv/DdxMgaJl2QC0pyfEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoWkCjiPcSyq/a1SVImmBiYali0u0U8JlhRI1Ypqb32VYbgYMz
	rO+GP2yKVmXsEpuJ9pypgwkOustcIMBkAUhFAIz2Up1CjWMVURUlXHKMLz5YfuDXkRG2I0DKBlT
	QfLiFPoOVjrDsF/SatXmH7O4BaB7teqU=
X-Gm-Gg: AZFdTZexk2KyYT8/eddV5l6R+WKjzqs+JOfbuA4e6bg8S3FHFUUNI3lnIxTvYnwrkPH
	hc9VotDed3WP/XBXKv4Jx5zmU6ShV9cphmzsslmUOIShPjEAK+9CThWZ7YPkJysQFgT8IPKiW/v
	F86snj1uthDuwJRvUEbK+cd5UnrxTpuT+/e0bicSvKFBXoOLY5ILCR8NPBK7xICT/taQ0ZAeaCV
	7ypDKWzUk+WsOLUozhZjaBAVREnWRIBYr5CpmZs7aG/9ZFsaoV/p5kAwaB0BJ2YZwlmt0Hmfw/L
	8+vaszUfNyi/jnIPrcF3sPVjS+uDUPXnSJvVsTw0e0hFnQ3eOPA/Sm0SJVRDNqFAQ69Sq3yB1J9
	MGieFTGoYomFeqJgmFDp/h54/CuE9oBtcjYj9zXBYiaqgvN97vmLDaEhDD7Hddkv1jcQ2M5qSJH
	gL
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id
 98e67ed59e1d1-3b86f59700emr6441609a91.12.1796924001095; Thu, 10 Dec 2026
 09:33:21 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <50C235A7-E60F-4C18-B775-F0FFE45E4DCD@gmail.com>
In-Reply-To: <50C235A7-E60F-4C18-B775-F0FFE45E4DCD@gmail.com>
From: Eugene Shalygin <eugene.shalygin@gmail.com>
Date: Thu, 10 Dec 2026 18:33:10 +0100
X-Gm-Features: Aa3M54qP9HALfsehAs_-ZjmHNbtOJ1sbfKyO40rQk35RXEdFdNlwviytZyvgOQM
Message-ID: <CAB95QATBeF8cE2LeWm1oFKTPu3Baqq53skQwKdxma_G-wxJ94w@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING
To: Mario Nuevo <marionuevo@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi!

On Thu, 10 Dec 2026 at 18:22, Mario Nuevo <marionuevo@gmail.com> wrote:
>
> From: Mario Nuevo <marionuevo@gmail.com>
> Subject: [PATCH] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING
>
> Add DMI match for the ASUS ROG STRIX Z490-A GAMING motherboard, which
> uses the same Embedded Controller layout
I can only guess what that is. Maybe "sensor configuration"?

> (also verified in out-of-tree zeule/asus-ec-sensors).
I don't think this clrification is needed.

> Tested on ROG STRIX Z490-A GAMING (T_Sensor, chipset, CPU, MB, VRM,
> CPU_OPT and VRM_HS).
>
> Signed-off-by: Mario Nuevo <marionuevo@gmail.com>

Reviewed-by: Eugene Shalygin <eugene.shalygin@gmail.com>

Thanks,
Eugene
