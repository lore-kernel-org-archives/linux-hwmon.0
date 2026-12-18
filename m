Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797621184;
	b=ZFbzWy/c3CbTAi+cj6f98UV5U0ocmyFb9iIuKaAYf9mY+W5wVs20VFYE06K7F/AtmFDT
	 I6VdhNDUdF1LP5L9w75f7BHhodrSpARVGF1QcErN1abSA9jPnO4fvH1kb6AHDHpi0nRM/
	 rOD+6SK6IrvcuybXh7XWNaTrs0qWH3w9E1WHCSsP6pbPojqVsdY8BDFj5z2V68z1lS5AM
	 q8pCjwEHgPjELThoCdKIoALRk0wcyALocT3W4o4b3qqVoUErxw75ynEIjAyilcbq7E5ca
	 Suu5Z8P0VkPzs41qzQnC3M0WGSp5tWv5jV/1/Yq3vjUe1l3eJ8wj1NKcmr8+/FxgRZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
	b=i26RpjbteF4y7T5oPINr46JkI0B1ieyXP6uLPYTyW0VFoDHh2FjW1a8mIGO49LpDa9Hf
	 o96phZtZzS7QCTR+wCj5T2n4jfq8zqseoxc2L+aP/8oU6lfCgiNpDSXNd9HBcB20Vb7AJ
	 qJsgeqro/Hd3aJYlSWDnKCLozFQwjMabmeTKfvZfqo1BI0Ba2OPdEtTEF6/+B6BIoUeKg
	 u87MEUNm/DtN4nBbvPDjHd7WQF2g9+/X1c4o47wW/jcC51ZDnwuGnmhWn+ZSr7W4GtOc2
	 QYhNVqZMQsXSaEoOSjR+LD9k0E4KIwaRX8DJC18qfXzP9Z6REFtX3G5nQRfzz1jdj4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOFdH1Zb;
	arc=fail smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3A9606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 19:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOFdH1Zb
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7c4178744so26374757b3.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 11:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621183; cv=none;
        d=google.com; s=arc-20260327;
        b=Butox4Z4xGKXxsEGJBn8vOPIPqdya3O38X+lAwwIlRQsMfhbUc8OxYXPd3pt5T0hXL
         WYLxVpj6WSRZVjEdISsV6vNw2tD4bETPIp+LOaiiZdALZqB5H5JbnuEKHMIVk8wa1btQ
         nte+zEU4Y7jteV7Y52R9CRomxAjW7X8z8+QH/DwJFn9KTBryV3JJwpmhA1LCooEdfH7d
         rg69uI1uhV4ScBy97s754H994fqLJkxLObPTTqfWeYaCeN5f/+2hA1bOkANGW8x/i4QE
         FaXxNNn4iq7ZHeAzS+KJYTkWnBYTR6OBjxM27wAgdsisZ8f2XV2yyCXc6ytzfGaDcwqU
         T3Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        fh=TKUXwAW7vmA0JoyE/zOA2kj+1/N70gklLtKUDK026tg=;
        b=cHHIOvTH+BCkW2/qBtGAK2/oANwSf4qK5B2xNazrt/Zy0V31jf5bA8bI6maMWMx5an
         gW+ii1jFHkYtuh2unArMS4yz9FhbNe8rEcydAzjl0VsC+UiXbDtJVtdB1NxZ9t1ENpkB
         CBB54bUgyxhhs7CrHRz6sA3N/AgZpzWleBLi/WNfJ6FY2zHovgbWVK9DDHF+q+Nee/6F
         KqFDgw39c4AkvNYHm0JrI0TD1dN5psirE1bdp0YWKSP11lik/GTbJSzm+6yVp9UN/IJR
         HQ5IuADSg6iqNT2kv+mBydAe/LPLWrQrtY04rQHHF3uJJ+Vpa/xRFMDQjAD/vM0dZjlx
         ULPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621183; x=1798225983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=qOFdH1ZbbdNv3A80O/NTNQknwN8uwUQo9Ow/J3jEM3Y3OEsK4TgX1N3OeneK2e1FZW
         Ijon/HoDf7LWANqkHlVhuZavb4peJqZw0Ukgymadl4QSrXtWcxVS4hUhse47Cy+tPKT1
         VRQVaOPYVu/65orcLq/rnZUqBqEIVULZdXk9IEJKTWM29Fa93leIZcJsBSjlTflg+z4U
         Q6b4nq7sanW8Gq6YGs//4s4J2kIrsxwn9thV+vwH77cyo4Y3vAXg/vIHgl5xEFK612+8
         iMMA1Hb958kDu0luDmeDiCho0QFzA8fPSTJLY2cS+W6o5fqcKMhE3tJNSc6NiWqY0AWp
         4erw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621183; x=1798225983;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=27NF/bGioTOkJRmNRErp4i9m0GFUoxVwWdGcviMjT1JoZGYwJfTyRchdLurDam9Vjj
         7cg8ZwEtUvfWmoENoNYpPvcC83wg5+D1DObfKg/rxWOBNDN1Fuv4N8wn4RZcSecF6rAX
         j6ih8y4XllZX+1scZsR53UEo+bYnC+iidXmiSH/KDJSgU+C3SWLRILvglIdYRYxAtlmL
         c+cM755Tm6IGQ4zhvTS2DWRq44aBWB0BtL/1TviJLY9U4S+Ros5X7SIQ+nNOWUm1YBph
         2Lx/t2D2jl2uvTV52BW62nMnsA7p0boJr7yz2Gx63nctKiivbqFlVS5sc4JDDgqeG3Li
         y+Cg==
X-Forwarded-Encrypted: i=1; AL+hErGFspWQKZwKPafPT85ym4W721yTcs/coVb1DaD5VfsgoJxHOhddUHlT46bVepnrMfXsQkC5nbCaaC1fpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEIKu+08z2z2UwZwoCC6ogdYfpTfHVObGgqQQt9o6mr3xEDy5p
	DVGQZZ7xHdyQGTUbzUw6B5zK5sFK4CqfcQTJPWGfp0AeylZVv+YwiIkYwpiETMn4SKuqcw/WnFM
	19uPhnDMt3aNrz83L5pk7O0d0Tij63b8=
X-Gm-Gg: AZFdTZdUUWLu6LrdBpsw8g2p2gmvD7rKdofTnX0tS+Q2wYNMb/tFSj155YG6jQOQco5
	Y/MUTCf4Kpl7VrR8JsuuymnmDuTaLif1UW/4ewtckSw2BX0O1zsoxuo+aWUfw4OE+FHQu1txPBk
	OER0VqVbZGhD5RY/wlqt4lCl8dAA3pZ2tvWySM6CDbS8XwcdXSyma+xkkoBWsaEHruEoypOpDWL
	SfhSFwn/PgvQ30mVt9G1UJNjSxM+VZB4Yq71l1SWVs7W6smZ3lrB20Suf7t05gBE3fle9uTzAjw
	xM6leEcNCcQu35ljnfndDMxbttNIfRweQr4P3L5e0nO4hM9FmbCEb0Zkk3yHo5bOtW2obbrie9J
	uNW9tr+PTkvJKSerDlQ5lxuK/5b1bOulEWuYVQWi7hSbXPKW4j+HnBnTszT+KcTJRUs3vEAjyQL
	hLYP9lycTYs4al1L4=
X-Received: by 2002:a05:690c:fd3:b0:8b7:ede9:5386 with SMTP id
 00721157ae682-8b7ede9547cmr17506737b3.53.1797621182662; Fri, 18 Dec 2026
 11:13:02 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
In-Reply-To: <20261218162238.765007e8@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:12:50 +0100
X-Gm-Features: Aa3M54rhsUu9-4JIwCOzgccwm_C-lrj57wBuKsOX1h59NssK8-iL-Vq1eZbT0tk
Message-ID: <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:22=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> it is hardwired internally, what about just adding .desc.supply_name
> to the driver?

max17135_vcom_desc in patch 2 has .supply_name =3D "vposneg". My board
names the rails "epd_vposneg" and "epd_vcom", so the lookup by name
fails and vcom gets the dummy regulator as its supply, without an
error.

I would rather not have the binding force the names, so I suggest
keeping the property, unless you see a better solution of course.

Regards,
Michiel
