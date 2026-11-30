Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034481;
	b=Gwon9b8q2UXgDMWMc4a57wGLo1aiF5YBxbzxzemp3qvx3rP36VJ5LJOlQVRUVj3v5Q5w
	 qmcWTN9O/RryqX8Gh3hrBwIsFgGDy13U3LEvf0fx/SOxPiKT6jxtOZZHp/vZYRgqvc873
	 dWK9EICtDnFSXz7yXSA4j5Wb+IvnOujZk3sqHlsY1KjMuLav61n/Nl3Uh4KpDhVpGi235
	 iZ+H7Zx9l5//ckcMN8cru1eGqCd6V+TEALeytUZzjWT8KjOPX3bTuBytG9GYMCHLTWze4
	 dW+fsVUHnxc9rrTHsAaEHb4fhDfMKKRATyuRwlBADahHBdauo/Ub85wQSxxitkjpjdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=be9cI/zyckID6N586Hk1+r+cpJX8iwdEMDfQXjAhmRs=;
	b=ISXhbKp6S6P2iXeIjUHMoDWO8CAyXcE3ihESLRNBoyeX0Bd7h2uouPHGMpOA/SVKv/Yv
	 vYX7lM74XQ6XiAjtxWKLHbHNrDVx16eD9ULm4lpT8sP16y1R4ClrnOMNsEMPj11D8oDdL
	 6LsJjf4Ri93vyNxMN+sa8S2xecAresVNXJJQFAMZ+FzltJ/JrtF2MkCMTIhIun8VkACtu
	 yy1+8E8TP7OwOwWMSMOJpZIwV9gKvWnG8G0Cua1UNYTWJYdNUkV6Z4oCB3m0/o0/KheJo
	 DIDZH6iDISXBO7VQxYyglDxlbE1Pdtl0B44aKQ1C1sxgtCm7RBJHt61y02dG74R2XDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upeKjEo7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A332E606A320
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 10:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A332E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upeKjEo7
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5366ae57896so106023991cf.3
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 02:28:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034479; cv=none;
        d=google.com; s=arc-20260327;
        b=OGeASZeDdol5AUibmC+KGKG6pmXyi/S2ROn6nBCIGC4UDp7NO+KecMZ+dFzusqRq5d
         p0LmlJZQ3w2F/qCRQvDU5hAotLH5YodFrPTG3Wo65gN6gr6kNxMhU5/cLyJ7Upk27M+W
         +cPgW9A3y9vz3VD9bhKaF2NZSBuVla/dEY8eiOFEaaUNFA6Ozczy0SzXe7XEWAcnNPOS
         I/xx6Uc/PxFrsCfr48NHrzyR/TGPmTzSgZXd7pO485RjgJztFlW+8Ef/2vF9PPZ3WLfl
         g282e0tkAOPuNkMYs64Sc82RabL2A0BbKwtVma6OdP7d2EYB0MwgZl0CsoiIPeRLh0rt
         X2Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=be9cI/zyckID6N586Hk1+r+cpJX8iwdEMDfQXjAhmRs=;
        fh=XEbE5H6+jI6LW7jZwvNq8HnlggKlr9zL/2DstZ/ifSo=;
        b=T0VknLKuKC16ZK4BsPG02AdMRFgTuKb70Nf6CV/ONiMC0an5lkI/GLaK8vs9/mbjAt
         gN57Q1q1gKypVtF8nuEEX6ujeQRLazYA7hTeEsksvSZrWIt1CY5+aZUTl0p/15KGJRjH
         GGLM4zKyCI1fZFdyGK7CZLg8OUk7PVQFjGzgrCl8vbYM9DQdM6o49r8iIcKdf3FaJeSG
         /qLGxbJLbJDNa5pVcBK1rVmzUoTPL8+dqZx78K/zhyzbRLGRHpi4KFa/09UeixpuLRLt
         BrhjV5HZtCfh6ipjdP31Ql/HCTfl953Gsh6+hY/SmD4YjiPJgbjHwxbKLbwMyft2Z+SZ
         nmSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034479; x=1796639279; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=be9cI/zyckID6N586Hk1+r+cpJX8iwdEMDfQXjAhmRs=;
        b=upeKjEo7TcOXE89prm2CeCYJUQPwwes+adei3XV3vvMNCDgaS9EZo9TX1+UeD4fswg
         CcS+IN3pkyWkUV+228JjyKEYE9buhrtxYfJ0Z1psfWokYDgOGn7YLgbxA8Uj+PGxPSQR
         N16N4j4ZCK2V2mWv2rULWzv/zuL0t87utSWM3Udlqa5tXM0Dl+FnOemGkqP0CXutemru
         zcjjn9IM20iIAGorX7kQumYa0EwDDbAmRyKcjIHnduk2Y11rFL4uFLvqTZ+Sj10Z+zOL
         Co5MfTtn56uOZKdJoij4LILv/zbB2ZxpN5l06kvRVkI7jQ3PCTV7CX84+YgXatbwUJiY
         nBQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034479; x=1796639279;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=be9cI/zyckID6N586Hk1+r+cpJX8iwdEMDfQXjAhmRs=;
        b=by1PnreQ2vRoYl5lTYrc47bSoHHB6Iw/6fg7phwCn7Zk9zZQ7vh7IF45Y9GXGxdXKw
         3kiUFtzPC7UF188TRn7NjDJG5lOB+j26vLLXAw0V0cEYT2/1TJGCy+R7SLCwflwNYKdJ
         pGsOwzUCr6pwYIib6tt4oTlUC0wvLEGYN8VjzgGo6lixev2uN/kzR4UfmlZSrZDO0vsk
         UrNdcXz/klVpiWO1InNZOOYCoRtIwPBB5prdXcqyZyBnIslVKNbnUi1PD9OdmxWxiuEp
         hwMJt/MMIGPvzQv/6EjlhifUv+Vuy0roNzmnVQINCxka9CyO3nLrMGSCGCchdEXe/DsX
         kQmA==
X-Gm-Message-State: APuU4Z8XeKsLlKxMuRZe56KfCllwCix0kHWK215ApjB+SfNvuDLfnHGv
	U24bQ3QBpk47RFyK/79Puxr5TstUx3GhKhp2l+vwINQMoh1VbilKLAlDs2kqvVLj5ETQ/2cO7X4
	ef7oP8fFj01eYQGG8Z2hkPW6kHLx5PD4=
X-Gm-Gg: AZFdTZcF6RTRZ/yn5Kat679wZPe0fx0EDirWq/00Zrtv+QlSiDofAsreUD2WEQqjpq4
	WuqURPcAXuoinrREyWMJW5cl270fbe/p0hIU5BUhlrUFxXTwB0MMyP7BzM17GC4WXm9sRIagdQY
	LEKE80gb0Tbt6NnEerezwRDP1dDE/+8XQmrcn8PiFFV/ozdkMwunu2aSGHZSPPe9lwTQZKugwbR
	uNHN80Rr5YK0CkjpaxvcFauC0L2rcEg+jf/ZpZ/vBOu23/5mJv8MT7/9rKHBWtfLEf5aGt57fHB
	LseK89r4W/UDOWvMUYf/RU5GSdW7INjLWjy9DLKb3iUvBqEQWm8eggjuqkZkOY752RNP0PkdB3n
	VJoxVISKmB9gHEofL2if/UBc78f6uvSExsvKY8g==
X-Received: by 2002:ac8:5d08:0:b0:536:5c86:cfd8 with SMTP id
 d75a77b69052e-55d76a27b13mr602333981cf.12.1796034479412; Mon, 30 Nov 2026
 02:27:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:27:58 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 19:25:24 +0900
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
In-Reply-To: <CAB95QASpx3=o9AwNAh=P5XCuhgve6BEuO7Q3N2acO5VwJO-xzQ@mail.gmail.com>
References: <20261128200952.2935-1-jdenheijer74@gmail.com> <20261128200952.2935-3-jdenheijer74@gmail.com>
 <CAB95QASpx3=o9AwNAh=P5XCuhgve6BEuO7Q3N2acO5VwJO-xzQ@mail.gmail.com>
Date: Mon, 30 Nov 2026 05:27:58 -0500
X-Gm-Features: Aa3M54oNuUs1Y6wSKZnnJSKx69rs7LMljF9_dvY67V9ENPqR4uOTySSRz38N2LA
Message-ID: <CAP-m2G7AiWE3vvPKcu30ExUm9+9NyUPYU_BW0kxTs0tVfpC+cw@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/3] hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI
 HERO EXT fan RPM
To: Eugene Shalygin <eugene.shalygin@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi Eugene,

I agree about the board names. The Wi-Fi entry can use
board_info_maximus_xi_hero_wifi, leaving board_info_maximus_xi_hero
for the non-Wi-Fi board.

The second mask was meant to keep the static board data immutable and
leave the optional channels off by default. A simpler approach would
be to select a board profile once at probe, using the extended profile
only for the exact non-Wi-Fi board with enable_ext_fan=1. Counting
and enumerating sensors could then both use board_info->sensors.

> If we need only bit 7, why combining it with garbage in `enabled`?

BIOS 2004 reads bank 0 register 0xd4, ORs the byte with 0x80 and
writes it back (PEbiosinterfaceDXE, RVAs 0x40f8 and 0x411d..0x4128).
Writing a literal 0x80 would also write zeros to bits 0..6. I don't
know what those bits mean or whether they are safe to clear; the
read-modify-write follows what the firmware actually does.

> What is this for?

The same getter combines the two RPM bytes and compares the result
with 0x00a5 at RVA 0x41b3..0x41be. It reports zero below 165 RPM and
keeps 165 itself. This reproduces the BIOS reading for the three EXT
fans. It is a reporting cutoff; I have no evidence that a fan cannot
physically turn below that speed.

Thanks,
John

On Mon, 30 Nov 2026 10:18:24 +0100, Eugene Shalygin
<eugene.shalygin@gmail.com> wrote:
> Hi!
> On Sat, 28 Nov 2026 at 21:12, John den Heijer <jdenheijer74@gmail.com> wrote:
> >
> > BIOS 2004 reads the three optional extension fan tachometers by writing
> > selector 0x0a, 0x0b or 0x0c to EC bank-0 register 0x43 and reading the
> > high and low RPM bytes from 0x57/0x58.
> >
> > Before the first read, or after a lost latch, the BIOS getter sets bit 7
> > of 0xd4 and bits 0-2 of 0x89. Reuse the upstream MAXIMUS IX EXTREME
> > selector path, but add this initialization only for the exact non-WiFi
> > MAXIMUS XI HERO DMI name. Keep the optional-card support default-off:
> > a reliable live card-presence detector has not been established.
> >
> > Enable the sensors with enable_ext_fan=1 only with the card installed.
> > Match BIOS 2004 by reporting extension readings below 165 RPM (0xa5)
> > as zero. If reinitialization fails, retry the whole sequence on the
> > next refresh even if the enable bit is already set.
> >
> > Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> > ---
> >  Documentation/hwmon/asus_ec_sensors.rst |  7 +++
> >  drivers/hwmon/asus-ec-sensors.c         | 78 +++++++++++++++++++++++--
> >  2 files changed, 80 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/hwmon/asus_ec_sensors.rst b/Documentation/hwmon/asus_ec_sensors.rst
> > index fb7704c46..580449ab7 100644
> > --- a/Documentation/hwmon/asus_ec_sensors.rst
> > +++ b/Documentation/hwmon/asus_ec_sensors.rst
> > @@ -108,3 +108,10 @@ Module Parameters
> >                 the stored in the driver value until it gets updated.
> >                 A special string ":GLOBAL_LOCK" can be passed to use the ACPI
> >                 global lock instead of a dedicated mutex.
> > +
> > + * enable_ext_fan: bool
> > +               Enable monitoring of the optional ASUS Fan Extension Card on the
> > +               ROG MAXIMUS XI HERO (non-WiFi). The default is false. Set
> > +               ``enable_ext_fan=1`` when loading the module only if the card is
> > +               installed. The driver cannot detect its presence. Reading any
> > +               hwmon input can trigger the EC writes that prepare the card.
> > diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> > index 6e06256a5..d9a42b26c 100644
> > --- a/drivers/hwmon/asus-ec-sensors.c
> > +++ b/drivers/hwmon/asus-ec-sensors.c
> > @@ -37,6 +37,7 @@
> >  #include <linux/unaligned.h>
> >
> >  static char *mutex_path_override;
> > +static bool enable_ext_fan;
> >
> >  /* Writing to this EC register switches EC bank */
> >  #define ASUS_EC_BANK_REGISTER  0xff
> > @@ -45,6 +46,9 @@ static char *mutex_path_override;
> >   * group of registers reports (e.g. one of the fans of the fan extension card).
> >   */
> >  #define ASUS_EC_SELECT_REGISTER        0x43
> > +#define ASUS_EC_EXT_FAN_RPM_MIN        0xa5
> > +#define ASUS_EC_EXT_FAN_ENABLE_REGISTER        0xd4
> > +#define ASUS_EC_EXT_FAN_CHANNEL_REGISTER       0x89
> >  #define SENSOR_LABEL_LEN       16
> >
> >  /*
> > @@ -414,6 +418,12 @@ static const struct ec_sensor_info sensors_family_intel_300[] = {
> >         [ec_sensor_fan_vrm_hs] = EC_SENSOR("VRM HS", hwmon_fan, 2, 0x00, 0xb2),
> >         [ec_sensor_fan_water_flow] =
> >                 EC_SENSOR("Water_Flow", hwmon_fan, 2, 0x00, 0xbc),
> > +       [ec_sensor_fan_ext_1] =
> > +               EC_SENSOR_SELECT("EXT_FAN1", hwmon_fan, 2, 0x00, 0x57, 0x0a),
> > +       [ec_sensor_fan_ext_2] =
> > +               EC_SENSOR_SELECT("EXT_FAN2", hwmon_fan, 2, 0x00, 0x57, 0x0b),
> > +       [ec_sensor_fan_ext_3] =
> > +               EC_SENSOR_SELECT("EXT_FAN3", hwmon_fan, 2, 0x00, 0x57, 0x0c),
> >         [ec_sensor_temp_water_in] =
> >                 EC_SENSOR("Water_In", hwmon_temp, 1, 0x01, 0x00),
> >         [ec_sensor_temp_water_out] =
> > @@ -484,6 +494,7 @@ static const struct ec_sensor_info sensors_family_intel_700[] = {
> >
> >  struct ec_board_info {
> >         unsigned long sensors;
> > +       bool ext_fan_capable;
> >         /*
> >          * Defines which mutex to use for guarding access to the state and the
> >          * hardware. Can be either a full path to an AML mutex or the
> > @@ -593,6 +604,16 @@ static const struct ec_board_info board_info_maximus_xi_hero = {
> >         .family = family_intel_300_series,
> >  };
> >
> > +static const struct ec_board_info board_info_maximus_xi_hero_ext = {
> > +       .sensors = SENSOR_SET_TEMP_CHIPSET_CPU_MB |
> > +               SENSOR_TEMP_T_SENSOR |
> > +               SENSOR_TEMP_VRM | SENSOR_SET_TEMP_WATER |
> > +               SENSOR_FAN_CPU_OPT | SENSOR_FAN_WATER_FLOW,
> > +       .ext_fan_capable = true,
> > +       .mutex_path = ASUS_HW_ACCESS_MUTEX_ASMX,
> > +       .family = family_intel_300_series,
> > +};
> > +
> >  static const struct ec_board_info board_info_maximus_z690_formula = {
> >         .sensors = SENSOR_TEMP_T_SENSOR | SENSOR_TEMP_VRM |
> >                 SENSOR_SET_TEMP_WATER | SENSOR_FAN_WATER_FLOW,
> > @@ -1004,7 +1025,7 @@ static const struct dmi_system_id dmi_table[] = {
> >         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG CROSSHAIR X870E HERO",
> >                                         &board_info_crosshair_x870e_hero),
> >         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS XI HERO",
> > -                                       &board_info_maximus_xi_hero),
> > +                                       &board_info_maximus_xi_hero_ext),
> >         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS XI HERO (WI-FI)",
> >                                         &board_info_maximus_xi_hero),
> Now these last two records read illogical. Maybe rename the one for
> WiFI to board_info_maximus_xi_hero_wifi?
>
> >         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS X HERO",
> > @@ -1135,6 +1156,9 @@ static bool unlock_global_acpi_lock(struct lock_data *data)
> >  struct ec_sensors_data {
> >         const struct ec_board_info *board_info;
> >         const struct ec_sensor_info *sensors_info;
> > +       unsigned long sensor_mask;
> I don't like how the sensors in the board into and the final mask are
> separated.
> > +       bool ext_fan_enabled;
> > +       bool ext_fan_initialized;
> >         struct ec_sensor *sensors;
> >         /*
> >          * EC registers to read from: (select << 16) + (bank << 8) + index,
> > @@ -1224,8 +1248,8 @@ static void setup_sensor_data(struct ec_sensors_data *ec)
> >         ec->nr_banks = 0;
> >         ec->nr_registers = 0;
> >
> > -       for_each_set_bit(i, &ec->board_info->sensors,
> > -                        BITS_PER_TYPE(ec->board_info->sensors)) {
> > +       for_each_set_bit(i, &ec->sensor_mask,
> > +                        BITS_PER_TYPE(ec->sensor_mask)) {
> >                 s->info_index = i;
> >                 s->cached_value = 0;
> >                 ec->nr_registers +=
> > @@ -1306,6 +1330,32 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
> >         return ec_write(ASUS_EC_BANK_REGISTER, bank);
> >  }
> >
> > +static int asus_ec_prepare_ext_fans(struct ec_sensors_data *ec)
> > +{
> > +       u8 enabled, channels;
> > +       int status;
> > +
> > +       status = ec_read(ASUS_EC_EXT_FAN_ENABLE_REGISTER, &enabled);
> > +       if (status)
> > +               return status;
> > +       if (ec->ext_fan_initialized && (enabled & BIT(7)))
> > +               return 0;
> > +
> > +       /* Retry both setup writes if reinitialization fails partway. */
> > +       ec->ext_fan_initialized = false;
> > +       status = ec_write(ASUS_EC_EXT_FAN_ENABLE_REGISTER, enabled | BIT(7));
> If we need only bit 7, why combining it with garbage in `enabled`?
> > +       if (status)
> > +               return status;
> > +       status = ec_read(ASUS_EC_EXT_FAN_CHANNEL_REGISTER, &channels);
> > +       if (status)
> > +               return status;
> > +       status = ec_write(ASUS_EC_EXT_FAN_CHANNEL_REGISTER,
> > +                         channels | GENMASK(2, 0));
> > +       if (!status)
> > +               ec->ext_fan_initialized = true;
> > +       return status;
> > +}
> > +
> >  static int asus_ec_block_read(const struct device *dev,
> >                               struct ec_sensors_data *ec)
> >  {
> > @@ -1325,6 +1375,11 @@ static int asus_ec_block_read(const struct device *dev,
> >                 dev_warn(dev,
> >                         "Concurrent access to the ACPI EC detected.\nRace condition possible.");
> >         }
> > +       if (ec->ext_fan_enabled) {
> > +               status = asus_ec_prepare_ext_fans(ec);
> > +               if (status)
> > +                       goto restore_bank;
> > +       }
> >
> >         /* read registers minimizing bank switches. */
> >         for (ibank = 0; ibank < ec->nr_banks; ibank++) {
> > @@ -1373,6 +1428,7 @@ restore_select:
> >                         break;
> >         }
> >
> > +restore_bank:
> >         restore_status = asus_ec_bank_switch(prev_bank, NULL);
> >         if (!status)
> >                 status = restore_status;
> > @@ -1503,8 +1559,11 @@ static int asus_ec_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
> >                 return ret;
> >
> >         sensor_info = get_sensor_info(state, sidx);
> > +       ec_sensor = get_ec_sensor_type(state, sidx);
> > +       if (state->ext_fan_enabled && ec_sensor >= ec_sensor_fan_ext_1 &&
> > +           ec_sensor <= ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_MIN)
> > +               value = 0;
> What is this for?
>
> >         if (sensor_info->type == hwmon_temp) {
> > -               ec_sensor = get_ec_sensor_type(state, sidx);
> >                 if ((environment_temp_sensors & BIT(ec_sensor)) &&
> >                     is_blank_temperature_value(value))
> >                         return -ENODATA;
> > @@ -1601,6 +1660,12 @@ static int asus_ec_probe(struct platform_device *pdev)
> >         ec_data->next_update = INITIAL_JIFFIES;
> >         dev_set_drvdata(dev, ec_data);
> >         ec_data->board_info = pboard_info;
> > +       ec_data->sensor_mask = pboard_info->sensors;
> > +       ec_data->ext_fan_enabled = pboard_info->ext_fan_capable &&
> > +                                  enable_ext_fan;
> > +       if (ec_data->ext_fan_enabled)
> > +               ec_data->sensor_mask |= SENSOR_FAN_EXT_1 |
> > +                                       SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3;
> >
> >         switch (ec_data->board_info->family) {
> >         case family_amd_400_series:
> > @@ -1645,7 +1710,7 @@ static int asus_ec_probe(struct platform_device *pdev)
> >                 return -EINVAL;
> >         }
> >
> > -       ec_data->nr_sensors = hweight_long(ec_data->board_info->sensors);
> > +       ec_data->nr_sensors = hweight_long(ec_data->sensor_mask);
> >         ec_data->sensors = devm_kzalloc_objs(dev, struct ec_sensor,
> >                                              ec_data->nr_sensors);
> >         if (!ec_data->sensors)
> > @@ -1745,6 +1810,9 @@ module_exit(asus_ec_exit);
> >  module_param_named(mutex_path, mutex_path_override, charp, 0);
> >  MODULE_PARM_DESC(mutex_path,
> >                  "Override ACPI mutex path used to guard access to hardware");
> > +module_param(enable_ext_fan, bool, 0);
> > +MODULE_PARM_DESC(enable_ext_fan,
> > +                "Enable Fan Extension Card sensors on ROG MAXIMUS XI HERO");
> >
> >  MODULE_AUTHOR("Eugene Shalygin <eugene.shalygin@gmail.com>");
> >  MODULE_DESCRIPTION(
> > --
> > 2.54.0 (Apple Git-157)
> >
>
> Cheers,
> Eugene
