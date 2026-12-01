Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114984;
	b=tNliMlNB2qfFv6wsh5po3Qw1toMgrEwxt/geIuSqVJwDoNFc0bNYfs6uO1jOcNY/TF0D
	 kV0iThhMfvgNsF3OZ7loMoikvFHcouA9XFH39H3dqzMqBKQKTdVNT25ZCyDBogIg5cxyv
	 uuQhjZqSXzzyr3vSjYKxFolg+3MzmVW+QB0fCX5fexCu/ww2ZXShQrNDylCoFbcRbubE3
	 eaIZ4RAdKz4s9x/E6LDFDV6RNWs1lA9Xid78V78v+VxUjN0ZMlaIgtkyMx9dy9ADMrg1Y
	 8l+SMzMN9zceKP4tbR4fSuXuqCp3iPoSFhBydI/9hCa+EOyYpM/jZYG1Dz6DeHzHS/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
	b=sHRcqFeY4hvAegjnQ3pzo5KRMc6ts1fjZ3bHIHU1cexh2LhnmVWHKlSWwXHJ1TSb8Ijj
	 s8TQwjEL2bjMxyvhsGz87DkMXzIqbcW7tRheCLUBNIRhZ4emSrH5GvKkirSvN9/noYu6O
	 8D5l2C96KMwsI2s7RoMmf83CzfyNiQqxtzBqni3ubK8rGwUxl0UMJ2M6DBuk0chPUMxTu
	 URbKj0Dxw+6Sg2LWrRRVZ19+gPZBR1Ds/aiIGK/lJtHEkSW72YImQdlBJAUxoxVKHsQGp
	 bXcntI6sR0LlltcY54TpH/HgnCGGP199ybhE1MpF3E/x6PqAgqC/SXXHkJ1p5STmvlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uNF+KRrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD25606A320
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 08:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD25606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uNF+KRrV
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1551158566b.2
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 00:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114982; cv=none;
        d=google.com; s=arc-20260327;
        b=OWENRTv/g+U6RzFlumpyMT6tzdpXv5VqxKrPl6v1ilhqG8SajQlaW4MaP64l/E5T6E
         vZDzXbi/dZDHb9m8BEsly35AInzc4PQIOImvmRcw6Gr91ig57iwbKFM96YffRZXgAiFr
         1+yswLKH+5+ZVaGYzsHQh7eoP/ykfg77xkGtrSyRcKdMsrszpCNarrILoK781MXwNXw9
         rxnzW9E817hjepIr5yZ7mNg9k499EucJJ08drKascitFUXF/aaMA5Xo8iXpWEnPhpa3N
         Y5jPj82MUE6SexvHwrOTBx6kWZfCNNV6h4Zzf2E+qNMO/fJbe++gmZ8BZ37IL5hSifgV
         VaSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        fh=N9Z87eG/HzL8ti0cgBStMTEqiW810YfndzyMugtMrHs=;
        b=C3MOMWbtXqN/VthbpUhtQyDvAWM8H/h44JxXTRTm1Ypa/dNnv+M3J+m39JBjqrAySF
         R9Hmpw/rJJG1eD7aO8kQN0a2K86/OGAApRqufhi9jLUwBowsbDTC4aLgNMjX0oi/DQB1
         RcJSn50bl1SvGpuL5iAfDKMymm8qO4zqgZrM7fijiRl1Exn2kBlxzageYAN37nXdQj+P
         tiXump8u3/WWg6ZZETlqPBTfOJci6NDiB5J8qu9yv8N13xezYi2qP5y1RbYRUOs0COUu
         VhjuMxKZS3ahZ9CwZ6Gy6PCKJ1ey3gD1H/UEZ4D/JwCwv0ivtQ6z1cVJS0pAqbzdaFZy
         he3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796114982; x=1796719782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        b=uNF+KRrVB0iCx8jjBibG1n/98/OuS4FaIIWcfe4nj5y3cWk/ANwaUppd6fY5rO3dLQ
         Rc8uCzqCFaJ8Ak6n7rcmgioZze+eBYXrVHLnOf433Y/DtayeZk5BfKaKEkTOv5gIUuuF
         MCLQ0Zx4rjQJt+p4tlrzhl9TCR/KPpwjM6N2XwQPYZibjD1IlV4vEIEXfgvjxe18M8O2
         5teP5tdZICV0dP9DO98PHOzkMVdOK1KlxMcZUIB33V7ijwmpZIW0vcikVaSVHBYvyWZL
         sWFbOlbnFzctd8jzr4euu4Hv646WnDYILtFnUl6M7Q0oRx7nYTrHN2AJ6LRnlmmt4QXi
         JumQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114982; x=1796719782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcZcjEFlsdR83dtALwl/anMovbMGrf2bXNXrDGmyO/c=;
        b=WN2gerfV+SaEQHUYFgixI+E6sNQcqXG+ViAOvj7JRAdF3uPoPS94mB4HFt4vgkCKUV
         VKE6qPb/75v+o3kE9/4UXXfulY8bjjYoUuQsF1Q3lCW+ioHvwni+P4P4JTzQtj+wWuJw
         IpL7VtG1VHneNHTO+sLeZAKkxVlBFaX522LhZLAIG2mxtGRpGwQ+Pj2HyFIJXsWaOAD6
         EFUEwH6ZN66/sQe20SUTdnIxpRgn9L7WVjYErK3RukKaUaXp2PGzGWgn5ZLP22YwdFsv
         2tZ6WrLFDkXGuv61QcMY58Az2MEt91CiRGGJl1jP3peSEGxb6daZhzXaA/L1WxRvdRlv
         1K6Q==
X-Gm-Message-State: APuU4Z/QpP37WUmM6CHb0YD9I98ycM6D1usqDef3PS/gp7xA1yw2omhE
	IHbwHMD3BL2qh9AII03Dn4dL51FuApeN/dQ5pLqQW7z3j/PH5XF2JQvT5nbmiSSsC9SuBjWDQ6X
	j92bCw5V+KACXhzKnE0xKVsRPT3G4PTMp/8Bag/kg8g==
X-Gm-Gg: AZFdTZcM1di3MkZKX4Xois/9GibYReAGFlLmLIgJKKy1Gxz7sBW/9QiWMkcflTHvQJB
	kywY6KxIWZja7sqi1Z5rSCBYPF4spivqIXohFDoAXj0DKD+5Hc3bXW9MldaEdegKLS7zLUIXbuB
	dy9Je+MoqDdIxlW30nX+XR/Z1aP90uJKHcPlxT+9dOlvsvWJq4KJLMAkr4gLLywOttqllBYLlQ1
	Z9T2inndcPEw6c670tKtVwiKBjJCegvLPA/mPDCZDe1JoHq4srG0mwKZRKrCkG5lKwY2V9vw7zo
	c0qhVp7Pze88j9MQOIlMQTpQ/HmxnXUIelmIafHewGLxqywt8Unf1dDSKqPuMYUUQ91WZBWawqG
	LyycGkxUeH5hp4tjdQCEfXVa9Qk7PVHCA7BRUKRKSs48T/8xwDaXWe/gb/i7LSAchkAwILJEdMf
	smg7mCtl+0zsNK/Jim
X-Received: by 2002:a17:907:ea8e:b0:c49:a235:8e0c with SMTP id
 a640c23a62f3a-c513aadb22dmr2791555466b.22.1796114982089; Tue, 01 Dec 2026
 00:49:42 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-ina4230-v6-0-6b389e3b48bd@flipper.net>
 <20261201-ina4230-v6-2-6b389e3b48bd@flipper.net> <sashiko-outbox-242857@kernel.org>
In-Reply-To: <sashiko-outbox-242857@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 12:49:32 +0400
X-Gm-Features: Aa3M54pGpwRwvaUAN8Gm_M3Ty9RpvmCBAsQVnx_635-A_DdA521lLe6q-N7nqsg
Message-ID: <CAKTNdwGraDoFei71HYEmEP_+eOXa-E71ZP52b31K2=-XUSG6Kg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] hwmon: Add support for TI INA4230 power monitor
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:37=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] hwmon: ina4230: missing regcache_mark_dirty() in
>   ina4230_restore()
> - [Medium] hwmon: ina4230: wrong regcache error assumption in
>   ina4230_write_enable()
> - [Medium] hwmon: (ina4230) missing power-down in ina4230_suspend() and
>   destructive reset in ina4230_resume()
> - [Low] hwmon: ina4230: duplicate dev_err_probe() and DT-only regulator
>   enable
> - [Low] hwmon: ina4230: positional initializer in struct i2c_device_id
>   table

All findings seem valid, I will address them in the next version. Thanks bo=
t.

Best regards,
Alexey
