Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796028958;
	b=GtCgVycOPsyHouVx6CoP4aG9o2AK9887eSR05b59D+hP+St1yDZgIyFfV4qzfc7O0A8H
	 IzrQDzvJJESY/pXP4mEuluDJI38Jae9ndC+ryUyccVzHyATxlcix1WwO1oPTIVnr8AswD
	 XWcgI0BUWFrPgdfX1aPmycSUQz+X8elh1mhDwxkjMt9TUfbA1KE79wfGPY+rex3mHty88
	 RlqzeU+NthPchByVhO9E0VQ41UE72PHeiqZ2shtKe5yLb4zSLfFSVHaNiGOhqgqQ6i0lc
	 OizNEFK/exPlWA2EKfsVO9BhTuREnTH2Gn16zXTprvXCpKQ35VpukxBK/LUDAvjb2qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hBR2eldXVkSfdLlfluv1+TWeGUhi8TJ3MZ3Pl9fTTkk=;
	b=CK/xlKJNOd8IxLrsUArZ9cH25reyz5FcjL3acJ5zWcq40H0QkYvP7AsY3Q/ShQGQDPtO
	 RtMVKY07y62ZT53vIJRf+mLtT7ySYjNzry46xFmnWSHXV4jLEtXKaXmNO80r6Vtxj4FHH
	 cyIDVT6Yc15dzYGHdt0cWavA50kX55ArFPFAH1cLSRPwO3v6fS5+Y/IjjO84cnWcUbLTS
	 1NU7vrnHO6fQC9Qw35t4CD3kT1llavQlBMzBFXsJpDEnSyorpvp44CPns7G2kgk4AoErZ
	 RXV2bFZbG5K9Kaie1ujkHNCztLU44UzT3RqqHcS8WDsAUddhlQ0qF3u+GHTBbKReyJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMDmkgRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2706606A32D
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 08:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2706606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMDmkgRV
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so2477735a91.3
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 00:55:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796028957; cv=none;
        d=google.com; s=arc-20260327;
        b=iUtTEE45rtLrJPafMTKd5TWf52VtPsC1Napu5uSFVkyoWYZhE1UI4O5+X2j9d21T7t
         VVWhZEmFYY5sMOvETDmIeamU8d11T+NtNdqAOHXdopKc6r/87Fj3LRRz0f1oBvF2wQ6d
         pQipp7kVE5s4+APHSxXTptc7RbhSFDVQV27vkDZ4F0klXSethXSmWu+3ErFGbOju70Di
         yqnXzpqTBt6NtDzp1/skXrB2OYDtaWrSugE7mMm+ipwvgAr4X3fZoWHeK5aWvC5J2yRf
         /4dMztDZeegeTygMPCdKtXZY+OaACrz+eKGIzHmnfGy2QIAVCKNrWXBCECFgiD0dZKEc
         21nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hBR2eldXVkSfdLlfluv1+TWeGUhi8TJ3MZ3Pl9fTTkk=;
        fh=NHVnxplLFskBSv+Ymj8thpLZBbLyxe5EWWvcjTOf/xw=;
        b=XaL2MjCGByZJ0rYGPJBrFgVF3SmGt3F5ra7EeAyg1oyy24DP+OSMmz4+8/KK2u63W3
         ARJ/6FTGrNFbxURLDin5DVnU9VSfZlYqQ9sky/505udX4pN+F0ShSRhJZJBoq5IPTg49
         8NJ6slIdRNbviBpHAkDej5jSDJvRS7tt+E8XDZMCu9XEKMgTtaefgXwa+BFBWma/rlsz
         cfsS3Zrwu78HtUkgU5EpA+8ufUH4Qn+6jA22Y8p0vZ5CfPJ+K5e6plT89g022tyKCsTu
         eXdfBJTZII6HglMueQett9JPjTReCJdSSKis5nGUACJv8r7gFewtQNoOe95zMrfKtJz7
         GDcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028957; x=1796633757; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBR2eldXVkSfdLlfluv1+TWeGUhi8TJ3MZ3Pl9fTTkk=;
        b=SMDmkgRV8PzCwLA2tmQ70x0s0S9gMLyu0oahYc+ImfnsdTfMcUxOJD3Ktz/noo3J9y
         PBrCiOmvUbpTSurFLTZBL4RNsAZvPmutXR+KMQDoXNWwQpQTfHgLQNtY1UrAkishGU6W
         tPTmqCwbzBgHTxVg4VYSn3kjBOJbYxSrGRwOOmNMcgQWNIJ9h3Lu74gdFpLRGKyGqcqi
         XHBpAv277HjgSGM0Duaww5vXgwf5e7zdz0Y6gAQjLV+X4IZDXVvMs0hBGSjIklwEg+Ce
         82cEPYdhj+wGa1UCHQ2F70f76SKVy8DH2Lh+WXzyRWEF26+OnmeWHerb9ThrZrTg3jy8
         /ktQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028957; x=1796633757;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hBR2eldXVkSfdLlfluv1+TWeGUhi8TJ3MZ3Pl9fTTkk=;
        b=mYlyyw4gsGk20/j3EezZngqHjtmDvDKqFxDIjXqWr2lqHjeLWC5zwuLvQr1xLIfq0P
         ZNM14F2m4AiPjIAIZUxfGD5vObMdnDqTUCiD7aogsxvubujDBp1CvvNZjnsduEiQiGUQ
         Nh/k7ZhqyZLEZ/inFNXiEiaEx2SfPeAHD+D/gU3N2IvZ7lni7Xxt2oRpxagf+mBVhH6F
         Bzqln1zhtzninshkWIjSJjwnmyrOHFw2zV+3twbsVJt7f0TdFvSJ2Mwp//+41hS5EgUl
         5drAYg7rbYXkTM1P6BF447nEuFjnofESrSxD8FJJZH6x7ss5QxV+u7dtzOZ+KXC47xj1
         O7cQ==
X-Gm-Message-State: APuU4Z+5NhulLcEWWMZVIxtzjdKCOgpvOsfe7Mwu0JqAbh5cUyP+7Pmf
	kFm/Pbd8qTh4SZ6k50+cJFkxpIvqm7zhCD30VGsyuaDlrYKPt4w1hoF13mZaTdTH8ennwV6Znym
	P7UPDEpJsJnwlAzB9C4ADkgTsN/LNhgvyaTA/Sh01yA==
X-Gm-Gg: AZFdTZcbWelcFctG2NenJG65Bwr5ilMnASpkwpnRCBhuHxNOPcqyj4QROAbfludBuZd
	9WfHEpb0+8PlCo/7oModoslh2d1/vDYKRkAO5b4UM4/EB4QTjD9maKp6GmhgeMx0m04NzUJxOb2
	6Z8cShfxHlTGfTSnPz3mCRbVREAWVKhdOXX3KPigZa0jPpgCvTCsQbMP+socvaetGDVPSJItYjU
	VxCjr2iGR4ujY1X4jn/q8yoew9jsfx8CbZPycRcKHrEtQCqu0OAFmsxM04MIiVxSM61du29+PPH
	Gkacwq9Y3eq5Mkn+DbN9yPic6/m5Ld2ndqxX6DlSb40O6/GLGGoLHf4CUa/TVSd1oBTEsE5nAAO
	XIpKGJjoAVDm1wy6eKJXMj9hZZvEiQa8pGJALXRUht9IYoYhvRHcyBbDyII7kLjfgCnfLJe2h/P
	wS
X-Received: by 2002:a17:90a:e7d0:b0:3ab:afca:1d79 with SMTP id
 98e67ed59e1d1-3b41c8d926amr31596577a91.21.1796028957017; Mon, 30 Nov 2026
 00:55:57 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128191225.2990-1-jdenheijer74@gmail.com> <20261128191225.2990-2-jdenheijer74@gmail.com>
In-Reply-To: <20261128191225.2990-2-jdenheijer74@gmail.com>
From: Eugene Shalygin <eugene.shalygin@gmail.com>
Date: Mon, 30 Nov 2026 09:55:45 +0100
X-Gm-Features: Aa3M54peFH80KWLjpRJvnGA3AwYW_AWP_Kc5vaqA1oz3iRi3hz7jFkobvQxozyA
Message-ID: <CAB95QATOdYA=KASd5zDayTrdz8+ppcdDmWeChsow0Sfjqm9gYg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/3] hwmon: (asus-ec-sensors) propagate EC read and
 selector errors
To: John den Heijer <jdenheijer74@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi!

On Sat, 28 Nov 2026 at 20:12, John den Heijer <jdenheijer74@gmail.com> wrote:
>
> On an EC or selector failure, asus_ec_block_read() can continue with a
> partial buffer. A successful final bank restore then reports success,
> so update_ec_sensors() publishes stale bytes.
>
> Propagate the first error. Attempt selector restoration in its bank,
> then restore the original bank. A failed restore also rejects the
> update. This changes the failure path for all supported boards.
>
> Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> ---
>  drivers/hwmon/asus-ec-sensors.c | 39 ++++++++++++++++++++++-----------
>  1 file changed, 26 insertions(+), 13 deletions(-)
>
> diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> index d0c01b825..6e06256a5 100644
> --- a/drivers/hwmon/asus-ec-sensors.c
> +++ b/drivers/hwmon/asus-ec-sensors.c
> @@ -1309,7 +1309,7 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
>  static int asus_ec_block_read(const struct device *dev,
>                               struct ec_sensors_data *ec)
>  {
> -       int ireg, ibank, status;
> +       int ireg, ibank, status, restore_status;
>         u8 bank, reg_bank, prev_bank, select, prev_select;
>         bool select_saved;
>
> @@ -1330,7 +1330,8 @@ static int asus_ec_block_read(const struct device *dev,
>         for (ibank = 0; ibank < ec->nr_banks; ibank++) {
>                 if (bank != ec->banks[ibank]) {
>                         bank = ec->banks[ibank];
> -                       if (asus_ec_bank_switch(bank, NULL)) {
> +                       status = asus_ec_bank_switch(bank, NULL);
> +                       if (status) {
>                                 dev_warn(dev, "EC bank switch to %d failed",
>                                          bank);
>                                 break;
> @@ -1345,24 +1346,36 @@ static int asus_ec_block_read(const struct device *dev,
>                         select = register_select(ec->registers[ireg]);
>                         if (select) {
>                                 if (!select_saved) {
> -                                       if (ec_read(ASUS_EC_SELECT_REGISTER,
> -                                                   &prev_select))
> -                                               continue;
> +                                       status = ec_read(ASUS_EC_SELECT_REGISTER,
> +                                                        &prev_select);
> +                                       if (status)
> +                                               goto restore_select;
>                                         select_saved = true;
>                                 }
> -                               if (ec_write(ASUS_EC_SELECT_REGISTER, select))
> -                                       continue;
> +                               status = ec_write(ASUS_EC_SELECT_REGISTER, select);
> +                               if (status)
> +                                       goto restore_select;
>                         }
> -                       ec_read(register_index(ec->registers[ireg]),
> -                               ec->read_buffer + ireg);
> +                       status = ec_read(register_index(ec->registers[ireg]),
> +                                        ec->read_buffer + ireg);
> +                       if (status)
> +                               goto restore_select;
>                 }
> +restore_select:
>                 /* restore the selector while still in its bank */
> -               if (select_saved &&
> -                   ec_write(ASUS_EC_SELECT_REGISTER, prev_select))
> -                       dev_warn(dev, "EC selector restore failed");
> +               if (select_saved) {
> +                       restore_status = ec_write(ASUS_EC_SELECT_REGISTER,
> +                                                 prev_select);
> +                       if (!status)
But the status was writen to restore_status? So we don't care about
that write? I don't understand the intent here.
> +                               status = restore_status;
> +               }
> +               if (status)
> +                       break;
>         }
>
> -       status = asus_ec_bank_switch(prev_bank, NULL);
> +       restore_status = asus_ec_bank_switch(prev_bank, NULL);
> +       if (!status)
... and here.
> +               status = restore_status;
>         return status;
>  }

The function becomes quite long and cumbersome to read...

Cheers,
Eugene
