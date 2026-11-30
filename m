Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034475;
	b=YmDqbvdJqpWg2HvdVxHew4YTXBUwWFkhJ4jc3RaaF9Kdc81fhIJAJBy/gYzngYQgGMMu
	 1h/hhS/eY1n9sqoalax5D6lKAUn4Eirq517D7M3Len90pNJGLj9eUoqZpnSiBWT4Q9ojn
	 9HJbAji86B560kEBZM6vuX7PHesVas60zxGINoV+JuSCKI//cxSWswKgKQh/1NbNulrUk
	 6udATdcZUCTY8u2Z1D7ay/iSO8kkaTk3pj4wRx30NcIVKSumQwkZfTDMVtsihAMjxvXd6
	 P89tN0x823YLIJcnE5VrPname22N148lE220bdjE+5V6tdID62Ze26BMSVO5y27zG/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=ePAxeUiVHW3FOEjd5IYzU2oMYuUEQC7NmBBgy5/+9bM=;
	b=H/N7aD/rJerl0DEelmr+C/DEIxsIBYOk9rk7xDZSUbck2ouL9aIfaMkz9kM/0TVPPxwp
	 dxeNkOB0Dc5odyedy1Y3UPiFmKFwwKJ2UpCeaReGJkPO3lmepX6Ru/kYl+jBdnJa/6gR6
	 eYvRmLrK/Qqquvy39LlHIOcrgun8Oy48D+dpb3UR/JE4NQshmtRH2SuA3vijKZMniNNlX
	 4oHC7y9t36FlbvL/K9R1Cj92aNpmYld4sDL+CPKphCeoY13ReZJy83KeKDD6s3pat1Exy
	 /5kP9wrG9C4GjND5BzI/U6iZcfF5Iq72e8qpbeDSHzc5lPdJ1xK9H/AHUF3HvQK4C4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNprsNXz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E7C606A31C
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 10:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E7C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNprsNXz
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so1096566185a.1
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 02:27:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034474; cv=none;
        d=google.com; s=arc-20260327;
        b=n5y0btfHVYfonJBxURv+osKOETu4WdzwspWM9bCs9L8msRBTp5isFlglJh8vqeUxuA
         FwfNPS+978QpwO0jnUoY59dzP3uT77259eomBRS580NgYVFaKGwuW1IFQYxdhOJszT+x
         8WANTojtV1P/0CsWqlttnEjebtypyk4Jh8p0D1xCrdLL325yw4X1jT6H5KvfBO4u99Us
         sDnqoFl0Gj50TG4jG/cl+/ggg/qEYztkRrru/FLr7iPD3MRRnHXlwgfXNorXSP2qk42W
         CVxhs1elgeTGbkA8uo4G613GVH5cHtiAAiCHIC82b9WmbcEpNnCn/IG/HEB+k7pdrYNh
         hC4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=ePAxeUiVHW3FOEjd5IYzU2oMYuUEQC7NmBBgy5/+9bM=;
        fh=XEbE5H6+jI6LW7jZwvNq8HnlggKlr9zL/2DstZ/ifSo=;
        b=orivRDOHSsvPZhFUxKGIPFUJClgX3vqGCdACaMymEBXaUH0QHdFLfIXWxWA7NMPd2c
         0S6B4POdWerT6QNC9OsXmG5ucocJ3ulpBsX0t/8npEu6AfWswgtLLEPlAD2jsd1fbh8Q
         gpOosqw4l1TyMdgi92rqUed/f8H8ErWZwETwM6ivQj50idHRh7tM8P3gIVA3BaN2KPgx
         FJfpoIKk6x4QppKpIN9uu99jzRMAoku1PNKFm7a+Ko6oL84UnTi7/OHsRlAwoWjKjIUd
         vBdHsMOcWm+y1zbpFyz/ysFjNby5deAijqUpzQs+dne/dJ/T9nrL43p9NKk98bP7LkKw
         wbCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034474; x=1796639274; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePAxeUiVHW3FOEjd5IYzU2oMYuUEQC7NmBBgy5/+9bM=;
        b=PNprsNXzDX5+RpXEffTFPNWFL6k3m/oCI/qnMR2VLwbkmmLx6NWe238JfeN3LxnOq+
         Mx+uPrRDIAIz6eEMxR9gONjygK3fn0zAD0FwEvwWlF/I3nHWLFMQ01Kdv6lViv4pTiOL
         iDIWhUd3ykBC/Ce1mTTn+vjI2UZ0jujRXnBzFJV57yTCv+pvhDFbsjWeuNGRpRZgJ9T/
         yDIT9HF/wbeiy5DMNt2Hj3ZSkryE2m5GEEqtOFEFWcBYwRd1YMwkmwUjHcuGEw4KnK80
         x++xUJC+rs6mZr1bBAmt3WhxAN6gMbpDPNUqkVVlPCDq+sx2/ABifcwIAMIuis+3MFkS
         BrsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034474; x=1796639274;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePAxeUiVHW3FOEjd5IYzU2oMYuUEQC7NmBBgy5/+9bM=;
        b=ak75jWGc+ktmgcjkCu80bmVH5M6NDmsNMphjyNFZDOehmDBGhdaSUZA62mjKRvLTIP
         RdkxL8RUuM3Qw2Q0Ghs7NXW6Rp5eMncFDqNf3CsWXzwIc7RFj3GdHQfShiYWHkEqqfsX
         oHk74WmV8Kwouh/vODGO2475QVJ3JKy7E3ppLurakqO6Gi9mOHDFCX1n/8NN2RrkqH0W
         sf45NLhRm7eeSDn7CVcEg2EukZIIkxFX94SKlAprPJq4fXjg0k38VnYUH4rw3YfPOHtZ
         iXdjbeetfy94+pcQ15CVO5p4Oq5rVbDR85dCkzwfZlo4j6GawTKEvipXz0NwSZWhXt78
         AkFg==
X-Gm-Message-State: APuU4Z/ggvluCptg58ft9WAx8TPrVjEzuajDg9kbzXrP5wmSoudE9lij
	MUfbpPf4Mp/PBZfkqBFIWmR6QG0LjeQ4QUmMWqEsF4fDuQCuYM8lE3AyyIpaZP+M4oF6cSyu8GX
	p/LDgLdU7ET6HEPqihxCMosgeZjLO7d4=
X-Gm-Gg: AZFdTZfWe1rz3P59G7uq+HPd1Dh6EZoNXGEZ/uXxarmYr3T2koMinyLM+DEypFismZf
	+12Kk0Ug1ClLBx8hAllXF7NqP+DCSqJDhO95eom1qS99gYx182Fjoszw4zp4xai6BFRJYovFM80
	TjrrOes1BBhXB4BqPqs6Fv80oFPl0J7YZw0gs3yL8hnmPxMc3XO/6j2eootaEE/AlEiULCmNfok
	gCLHpB5iEcVyywol1la3eYWwyaxGV9LLj/oimslkdisRPVoCgjjxJ5qtDyOaskwfb6+yIJ0yggH
	Tupo9XSvO1xJNt6vEfOrTb5Sow5fGeWxJo4NdJ3YjBpy7zfh8B8K2s59oxZ9VRyDoo3/siUrE7H
	eKkrJDrJoWO9Lc3798W8iTM7i0CZay+OskqpXrQ==
X-Received: by 2002:a05:620a:8389:b0:942:a42a:78a2 with SMTP id
 af79cd13be357-949ba9ffe27mr6029611885a.31.1796034474358; Mon, 30 Nov 2026
 02:27:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 19:27:53 +0900
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:25:23 -0500
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: John den Heijer <jdenheijer74@gmail.com>
In-Reply-To: <CAB95QATOdYA=KASd5zDayTrdz8+ppcdDmWeChsow0Sfjqm9gYg@mail.gmail.com>
References: <20261128191225.2990-1-jdenheijer74@gmail.com> <20261128191225.2990-2-jdenheijer74@gmail.com>
 <CAB95QATOdYA=KASd5zDayTrdz8+ppcdDmWeChsow0Sfjqm9gYg@mail.gmail.com>
Date: Mon, 30 Nov 2026 19:27:53 +0900
X-Gm-Features: Aa3M54o9k2GJwFYXEvJr8Vk-67zCOM4ckPMwzBnv8Hw_Qju2PjdXLJDS3BWNDpc
Message-ID: <CAP-m2G772c2YmuWV7wd+9tkZvQfsHryWnWkrzSribT=Dicqagg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/3] hwmon: (asus-ec-sensors) propagate EC read and
 selector errors
To: Eugene Shalygin <eugene.shalygin@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi Eugene,

> But the status was writen to restore_status? So we don't care about
> that write? I don't understand the intent here.

The intent is to attempt cleanup and return the first error from
asus_ec_block_read(). If the sensor read succeeds but restoring the
selector fails, we return the selector restore error. If both fail,
we return the read error. The same rule applies when restoring the
original bank. A later successful restore must not turn a partial
read into a successful cache update.

You're right that a second failure during cleanup is then invisible:
the caller gets one error and v3 also drops the old selector-restore
warning. At the hwmon interface a failed refresh maps to -EIO anyway.
I think a per-bank read helper that restores its own saved selector
would make this easier to follow. The outer function could then own
the bank restore, with a diagnostic if cleanup itself fails.

Thanks,
John

On Mon, 30 Nov 2026 09:55:45 +0100, Eugene Shalygin
<eugene.shalygin@gmail.com> wrote:
> Hi!
>
> On Sat, 28 Nov 2026 at 20:12, John den Heijer <jdenheijer74@gmail.com> wrote:
> >
> > On an EC or selector failure, asus_ec_block_read() can continue with a
> > partial buffer. A successful final bank restore then reports success,
> > so update_ec_sensors() publishes stale bytes.
> >
> > Propagate the first error. Attempt selector restoration in its bank,
> > then restore the original bank. A failed restore also rejects the
> > update. This changes the failure path for all supported boards.
> >
> > Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> > ---
> >  drivers/hwmon/asus-ec-sensors.c | 39 ++++++++++++++++++++++-----------
> >  1 file changed, 26 insertions(+), 13 deletions(-)
> >
> > diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> > index d0c01b825..6e06256a5 100644
> > --- a/drivers/hwmon/asus-ec-sensors.c
> > +++ b/drivers/hwmon/asus-ec-sensors.c
> > @@ -1309,7 +1309,7 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
> >  static int asus_ec_block_read(const struct device *dev,
> >                               struct ec_sensors_data *ec)
> >  {
> > -       int ireg, ibank, status;
> > +       int ireg, ibank, status, restore_status;
> >         u8 bank, reg_bank, prev_bank, select, prev_select;
> >         bool select_saved;
> >
> > @@ -1330,7 +1330,8 @@ static int asus_ec_block_read(const struct device *dev,
> >         for (ibank = 0; ibank < ec->nr_banks; ibank++) {
> >                 if (bank != ec->banks[ibank]) {
> >                         bank = ec->banks[ibank];
> > -                       if (asus_ec_bank_switch(bank, NULL)) {
> > +                       status = asus_ec_bank_switch(bank, NULL);
> > +                       if (status) {
> >                                 dev_warn(dev, "EC bank switch to %d failed",
> >                                          bank);
> >                                 break;
> > @@ -1345,24 +1346,36 @@ static int asus_ec_block_read(const struct device *dev,
> >                         select = register_select(ec->registers[ireg]);
> >                         if (select) {
> >                                 if (!select_saved) {
> > -                                       if (ec_read(ASUS_EC_SELECT_REGISTER,
> > -                                                   &prev_select))
> > -                                               continue;
> > +                                       status = ec_read(ASUS_EC_SELECT_REGISTER,
> > +                                                        &prev_select);
> > +                                       if (status)
> > +                                               goto restore_select;
> >                                         select_saved = true;
> >                                 }
> > -                               if (ec_write(ASUS_EC_SELECT_REGISTER, select))
> > -                                       continue;
> > +                               status = ec_write(ASUS_EC_SELECT_REGISTER, select);
> > +                               if (status)
> > +                                       goto restore_select;
> >                         }
> > -                       ec_read(register_index(ec->registers[ireg]),
> > -                               ec->read_buffer + ireg);
> > +                       status = ec_read(register_index(ec->registers[ireg]),
> > +                                        ec->read_buffer + ireg);
> > +                       if (status)
> > +                               goto restore_select;
> >                 }
> > +restore_select:
> >                 /* restore the selector while still in its bank */
> > -               if (select_saved &&
> > -                   ec_write(ASUS_EC_SELECT_REGISTER, prev_select))
> > -                       dev_warn(dev, "EC selector restore failed");
> > +               if (select_saved) {
> > +                       restore_status = ec_write(ASUS_EC_SELECT_REGISTER,
> > +                                                 prev_select);
> > +                       if (!status)
> But the status was writen to restore_status? So we don't care about
> that write? I don't understand the intent here.
> > +                               status = restore_status;
> > +               }
> > +               if (status)
> > +                       break;
> >         }
> >
> > -       status = asus_ec_bank_switch(prev_bank, NULL);
> > +       restore_status = asus_ec_bank_switch(prev_bank, NULL);
> > +       if (!status)
> ... and here.
> > +               status = restore_status;
> >         return status;
> >  }
>
> The function becomes quite long and cumbersome to read...
>
> Cheers,
> Eugene
