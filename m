Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030316;
	b=e0bxNv7Lb3BpEOYocpILtrrW4U7Hma+cR+7MTBJJOIhIvR8KX5RNMKJol7JjnMlB8oP9
	 E2I0B4vXdsdRS7LCqanUlcsPfXzKFQ/848kfzwxqqi7E58AIZAmXXI8N5jJ1r9TBEFi6B
	 s4Di6TXpE59bgt90KuPLT9SCylhorOW8zZoRT6KIWkW8NC0Wpt44NIy4thFr7mEvEnCS4
	 TcnWrMuviefM99z2l/yhLThRZhtou0FbXcVmmFcHckt4c6qfwBSu94AFVErxWK0yTWFjM
	 n1eFXohp5BW9g6+tcIjCiPegFe2rFnEeL2HpaiIH3KVvu4Ut/LBu8FRD/0uFxhb3Qsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EIqIMYTJXwXDB4W8pgmHxBaN6Vemv+OXbLSTXCYsrYo=;
	b=yZjgKU7V08NgVTus9JujMhw0YrwmYhSicABBCa+UKuzDkP3ivc8WCRtn54y/0cytH2JL
	 XC5dgL8m/ErkzSlBCOTdXMP6mWPi1w07ERflWnDLyqE8PVqP9Z/RA5bkKJeUfjYrM3X1o
	 f6VesrYHGCZcCI5zmIAVKsnpEqj8jA48iyxJtPaYolShL8Hu8k1thZGP6povk2h1R9oo5
	 QpyoWqsnYQ1hxAViLV997rNsBgDyg8OgyvnHGwUyc0ysZxlppXA/qkqbj/Ekb0XcyF2Q+
	 jEFWdJ5lT3yaeJ/JVYInyc3N9NLPRRTzH2gfpNTlq2CFOQAeEh9PDvL7YHacXNzQUBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4jBiF+0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E29606A320
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 09:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E29606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4jBiF+0
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so4700743a12.0
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 01:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030315; cv=none;
        d=google.com; s=arc-20260327;
        b=HT1UuUDqKwKUfQAa2OrDOR/OdgTj8X68tMnddTEcEAO6Tlt4kjg84X1ioHrSTwA1Mt
         fGUBSltq3sO6W7jnFOpuW0mt6Hj74uYrpf1bUZ30Yc4NkyqcVKHsa10eEn+A2rjhd7K6
         +8342UGTAGhBO/fRDznOfv8abZtsYQuHVxtxqgWAXblQ5JyTcQDZZAj2KFDYjglUL122
         rhpM7dmjfgBbXTaLmpzq0XuU6ny+EMD3MJgt2DITFDMXM9a2FUqWlUo0jN2fepQ1ZnHs
         oTNtM+y7v4NOMO9SllO+GX96/S5UWxWZQtUXeNubZt/+IyNfKWqMFNKn6humngM8Fzrv
         wu3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EIqIMYTJXwXDB4W8pgmHxBaN6Vemv+OXbLSTXCYsrYo=;
        fh=NHVnxplLFskBSv+Ymj8thpLZBbLyxe5EWWvcjTOf/xw=;
        b=XoAkh2eKF+/UWJu0VmugguoKbNVU8BpLR2xOPRWdzr408OyWSsLG/y7UDLIyOXrsvm
         1t993Yebu4ap6Ai3OAHjf9A9UrOCKqt5y8ahbD4IljDvD2eELRne1DXhOqfQttE/IoV4
         2nYJtFjqb+l9PI50uCzoPDVzk37642j4QL9f969hWgMk9IjMKtq2wSa9opx3j09TWxJy
         HQtPk7BHQ/hstNwJ8ANMNRke6bgQAdbeB98VeY7hfrotaS5G4/eXtBGwb30YtBrNdrdE
         Tqkhcfv+X2FFZEPsxIckSSBaeDoGNn8pqKY7FUiD3o68qFfiwtUVYkJPgkwNg2AMbIt2
         XV1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030315; x=1796635115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EIqIMYTJXwXDB4W8pgmHxBaN6Vemv+OXbLSTXCYsrYo=;
        b=y4jBiF+0Siw9ayCCyx3FThWZDQsdrc1QeYDPCnqNlmxf8Y6bpvW0qoCzTHJpteKSeD
         Nygzw5EIjc7USUxsCJxGOoyzdhm93EsaQPk4BROWGfKvzZWd+zxClN7nQLShcZkBx6qA
         5Y/iozVILwfXj5gkgatWnYmDaIfr2nlzub5kgLfhEPgNRXUzejox5ui9mIQ2RgEwwZVf
         6AoulhtimQba+98f3lVxmrquC1s5aABejE4zoqrEV78fS34mf1VZ5ogNk/lUBX31WFMT
         3u0ZzA8JfRSztk0E09xp7BTjxTKX/WpL7nITBCve5huMNQLYgMSvCO9nhUNLtt9O0vsS
         Yz9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030315; x=1796635115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EIqIMYTJXwXDB4W8pgmHxBaN6Vemv+OXbLSTXCYsrYo=;
        b=G3Z4KhYBbq/lSzOamcwcEn8GRmdnWnkpYnnctTnLGMs79J9znZ14ZLdgdCnW2W6sjD
         EaF1DCpFGs5PGn+9RNdLPr9NZxugQIxVlTpqUgxWQNLZbLomDZGF0lS1a8ir2WIVt/ss
         ex2GXtmP06FapWpn0AcJNf3K9+5ptTVcexXkEgxwDeINu61zuIVzcSZRsgJduK/c6D3I
         ha8HnN+4+gDFwPy0QnEQvptb5YANCdFzX+T0Nujt6lAFn2eQAXtB/Jlf1ZJs3/9qDKP4
         DioQmmAiQrCZLM+z2boIruM+t3WtQ0eC4G5QQ3nMt2bFWYnwdYtDmRzJbhOQSh5onu5F
         VreA==
X-Gm-Message-State: APuU4Z89e4aN8ZfltsBuZpF/vqMwirwLg96M5hJHzjV6CENyI6Oxxl/G
	KIQPAv3Eu1YAjk1guUIaY/tCgZuNIfqaJS3gem/hlouhxRoAEo+L0YMMeFOroUM7ZBwGH40VLOM
	SlN1sIud54TdnNC5r0uqJX5GjyHeSuVM=
X-Gm-Gg: AZFdTZdLJg/K9I1jQ7n3Wc3LSI4F19nCz7ej6sy2rlsgSN0Mgvi8pJI051bfK1zFC+E
	6z0MrMQeApcMqt4+Fif4agJMMRZ6S/4aAzBlhePIVEmoAjtMWSF95jgRWaPrdtnE1VsmvK5ws9Q
	Wz8gTnq7wrzQUttIGsp56MsjW2LRk/Ih6xPpqKO6FPKgnbqB1coPOTpnUe0ZmGmlWOz5E+Ib4Pf
	JzxMScaw8dB8WUoiLNMNwEvYURQe8lzyBms99q26QsrkzwK8N3xS/SMS51HVSnOtSOgPOnpUAYh
	uvwWlUsU0Yd+AmlQmELx4BP378VfxdUSR2+EO6rQZZf7rzHvoSdo8zSnr8BB5Ke6V2R4is80KTC
	Sd7PusvniB8ou5OZ+pNeAqANEdZndk1hEbkQ+YK12FRXproSGY9ri/t9mWq93ri/sle7nVU+1UX
	8eqA==
X-Received: by 2002:a17:90b:2c84:b0:3b3:c18f:d8e3 with SMTP id
 98e67ed59e1d1-3b41c98a445mr24518201a91.20.1796030315228; Mon, 30 Nov 2026
 01:18:35 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128200952.2935-1-jdenheijer74@gmail.com> <20261128200952.2935-3-jdenheijer74@gmail.com>
In-Reply-To: <20261128200952.2935-3-jdenheijer74@gmail.com>
From: Eugene Shalygin <eugene.shalygin@gmail.com>
Date: Mon, 30 Nov 2026 10:18:24 +0100
X-Gm-Features: Aa3M54ppq7uOK93tTSKMqY8b4akuw8kDDwEh_cJ_eRZE_FjzzZN-s3wn7S3YW_s
Message-ID: <CAB95QASpx3=o9AwNAh=P5XCuhgve6BEuO7Q3N2acO5VwJO-xzQ@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/3] hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI
 HERO EXT fan RPM
To: John den Heijer <jdenheijer74@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi!
On Sat, 28 Nov 2026 at 21:12, John den Heijer <jdenheijer74@gmail.com> wrote:
>
> BIOS 2004 reads the three optional extension fan tachometers by writing
> selector 0x0a, 0x0b or 0x0c to EC bank-0 register 0x43 and reading the
> high and low RPM bytes from 0x57/0x58.
>
> Before the first read, or after a lost latch, the BIOS getter sets bit 7
> of 0xd4 and bits 0-2 of 0x89. Reuse the upstream MAXIMUS IX EXTREME
> selector path, but add this initialization only for the exact non-WiFi
> MAXIMUS XI HERO DMI name. Keep the optional-card support default-off:
> a reliable live card-presence detector has not been established.
>
> Enable the sensors with enable_ext_fan=1 only with the card installed.
> Match BIOS 2004 by reporting extension readings below 165 RPM (0xa5)
> as zero. If reinitialization fails, retry the whole sequence on the
> next refresh even if the enable bit is already set.
>
> Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> ---
>  Documentation/hwmon/asus_ec_sensors.rst |  7 +++
>  drivers/hwmon/asus-ec-sensors.c         | 78 +++++++++++++++++++++++--
>  2 files changed, 80 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/hwmon/asus_ec_sensors.rst b/Documentation/hwmon/asus_ec_sensors.rst
> index fb7704c46..580449ab7 100644
> --- a/Documentation/hwmon/asus_ec_sensors.rst
> +++ b/Documentation/hwmon/asus_ec_sensors.rst
> @@ -108,3 +108,10 @@ Module Parameters
>                 the stored in the driver value until it gets updated.
>                 A special string ":GLOBAL_LOCK" can be passed to use the ACPI
>                 global lock instead of a dedicated mutex.
> +
> + * enable_ext_fan: bool
> +               Enable monitoring of the optional ASUS Fan Extension Card on the
> +               ROG MAXIMUS XI HERO (non-WiFi). The default is false. Set
> +               ``enable_ext_fan=1`` when loading the module only if the card is
> +               installed. The driver cannot detect its presence. Reading any
> +               hwmon input can trigger the EC writes that prepare the card.
> diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> index 6e06256a5..d9a42b26c 100644
> --- a/drivers/hwmon/asus-ec-sensors.c
> +++ b/drivers/hwmon/asus-ec-sensors.c
> @@ -37,6 +37,7 @@
>  #include <linux/unaligned.h>
>
>  static char *mutex_path_override;
> +static bool enable_ext_fan;
>
>  /* Writing to this EC register switches EC bank */
>  #define ASUS_EC_BANK_REGISTER  0xff
> @@ -45,6 +46,9 @@ static char *mutex_path_override;
>   * group of registers reports (e.g. one of the fans of the fan extension card).
>   */
>  #define ASUS_EC_SELECT_REGISTER        0x43
> +#define ASUS_EC_EXT_FAN_RPM_MIN        0xa5
> +#define ASUS_EC_EXT_FAN_ENABLE_REGISTER        0xd4
> +#define ASUS_EC_EXT_FAN_CHANNEL_REGISTER       0x89
>  #define SENSOR_LABEL_LEN       16
>
>  /*
> @@ -414,6 +418,12 @@ static const struct ec_sensor_info sensors_family_intel_300[] = {
>         [ec_sensor_fan_vrm_hs] = EC_SENSOR("VRM HS", hwmon_fan, 2, 0x00, 0xb2),
>         [ec_sensor_fan_water_flow] =
>                 EC_SENSOR("Water_Flow", hwmon_fan, 2, 0x00, 0xbc),
> +       [ec_sensor_fan_ext_1] =
> +               EC_SENSOR_SELECT("EXT_FAN1", hwmon_fan, 2, 0x00, 0x57, 0x0a),
> +       [ec_sensor_fan_ext_2] =
> +               EC_SENSOR_SELECT("EXT_FAN2", hwmon_fan, 2, 0x00, 0x57, 0x0b),
> +       [ec_sensor_fan_ext_3] =
> +               EC_SENSOR_SELECT("EXT_FAN3", hwmon_fan, 2, 0x00, 0x57, 0x0c),
>         [ec_sensor_temp_water_in] =
>                 EC_SENSOR("Water_In", hwmon_temp, 1, 0x01, 0x00),
>         [ec_sensor_temp_water_out] =
> @@ -484,6 +494,7 @@ static const struct ec_sensor_info sensors_family_intel_700[] = {
>
>  struct ec_board_info {
>         unsigned long sensors;
> +       bool ext_fan_capable;
>         /*
>          * Defines which mutex to use for guarding access to the state and the
>          * hardware. Can be either a full path to an AML mutex or the
> @@ -593,6 +604,16 @@ static const struct ec_board_info board_info_maximus_xi_hero = {
>         .family = family_intel_300_series,
>  };
>
> +static const struct ec_board_info board_info_maximus_xi_hero_ext = {
> +       .sensors = SENSOR_SET_TEMP_CHIPSET_CPU_MB |
> +               SENSOR_TEMP_T_SENSOR |
> +               SENSOR_TEMP_VRM | SENSOR_SET_TEMP_WATER |
> +               SENSOR_FAN_CPU_OPT | SENSOR_FAN_WATER_FLOW,
> +       .ext_fan_capable = true,
> +       .mutex_path = ASUS_HW_ACCESS_MUTEX_ASMX,
> +       .family = family_intel_300_series,
> +};
> +
>  static const struct ec_board_info board_info_maximus_z690_formula = {
>         .sensors = SENSOR_TEMP_T_SENSOR | SENSOR_TEMP_VRM |
>                 SENSOR_SET_TEMP_WATER | SENSOR_FAN_WATER_FLOW,
> @@ -1004,7 +1025,7 @@ static const struct dmi_system_id dmi_table[] = {
>         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG CROSSHAIR X870E HERO",
>                                         &board_info_crosshair_x870e_hero),
>         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS XI HERO",
> -                                       &board_info_maximus_xi_hero),
> +                                       &board_info_maximus_xi_hero_ext),
>         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS XI HERO (WI-FI)",
>                                         &board_info_maximus_xi_hero),
Now these last two records read illogical. Maybe rename the one for
WiFI to board_info_maximus_xi_hero_wifi?

>         DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS X HERO",
> @@ -1135,6 +1156,9 @@ static bool unlock_global_acpi_lock(struct lock_data *data)
>  struct ec_sensors_data {
>         const struct ec_board_info *board_info;
>         const struct ec_sensor_info *sensors_info;
> +       unsigned long sensor_mask;
I don't like how the sensors in the board into and the final mask are
separated.
> +       bool ext_fan_enabled;
> +       bool ext_fan_initialized;
>         struct ec_sensor *sensors;
>         /*
>          * EC registers to read from: (select << 16) + (bank << 8) + index,
> @@ -1224,8 +1248,8 @@ static void setup_sensor_data(struct ec_sensors_data *ec)
>         ec->nr_banks = 0;
>         ec->nr_registers = 0;
>
> -       for_each_set_bit(i, &ec->board_info->sensors,
> -                        BITS_PER_TYPE(ec->board_info->sensors)) {
> +       for_each_set_bit(i, &ec->sensor_mask,
> +                        BITS_PER_TYPE(ec->sensor_mask)) {
>                 s->info_index = i;
>                 s->cached_value = 0;
>                 ec->nr_registers +=
> @@ -1306,6 +1330,32 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
>         return ec_write(ASUS_EC_BANK_REGISTER, bank);
>  }
>
> +static int asus_ec_prepare_ext_fans(struct ec_sensors_data *ec)
> +{
> +       u8 enabled, channels;
> +       int status;
> +
> +       status = ec_read(ASUS_EC_EXT_FAN_ENABLE_REGISTER, &enabled);
> +       if (status)
> +               return status;
> +       if (ec->ext_fan_initialized && (enabled & BIT(7)))
> +               return 0;
> +
> +       /* Retry both setup writes if reinitialization fails partway. */
> +       ec->ext_fan_initialized = false;
> +       status = ec_write(ASUS_EC_EXT_FAN_ENABLE_REGISTER, enabled | BIT(7));
If we need only bit 7, why combining it with garbage in `enabled`?
> +       if (status)
> +               return status;
> +       status = ec_read(ASUS_EC_EXT_FAN_CHANNEL_REGISTER, &channels);
> +       if (status)
> +               return status;
> +       status = ec_write(ASUS_EC_EXT_FAN_CHANNEL_REGISTER,
> +                         channels | GENMASK(2, 0));
> +       if (!status)
> +               ec->ext_fan_initialized = true;
> +       return status;
> +}
> +
>  static int asus_ec_block_read(const struct device *dev,
>                               struct ec_sensors_data *ec)
>  {
> @@ -1325,6 +1375,11 @@ static int asus_ec_block_read(const struct device *dev,
>                 dev_warn(dev,
>                         "Concurrent access to the ACPI EC detected.\nRace condition possible.");
>         }
> +       if (ec->ext_fan_enabled) {
> +               status = asus_ec_prepare_ext_fans(ec);
> +               if (status)
> +                       goto restore_bank;
> +       }
>
>         /* read registers minimizing bank switches. */
>         for (ibank = 0; ibank < ec->nr_banks; ibank++) {
> @@ -1373,6 +1428,7 @@ restore_select:
>                         break;
>         }
>
> +restore_bank:
>         restore_status = asus_ec_bank_switch(prev_bank, NULL);
>         if (!status)
>                 status = restore_status;
> @@ -1503,8 +1559,11 @@ static int asus_ec_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>                 return ret;
>
>         sensor_info = get_sensor_info(state, sidx);
> +       ec_sensor = get_ec_sensor_type(state, sidx);
> +       if (state->ext_fan_enabled && ec_sensor >= ec_sensor_fan_ext_1 &&
> +           ec_sensor <= ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_MIN)
> +               value = 0;
What is this for?

>         if (sensor_info->type == hwmon_temp) {
> -               ec_sensor = get_ec_sensor_type(state, sidx);
>                 if ((environment_temp_sensors & BIT(ec_sensor)) &&
>                     is_blank_temperature_value(value))
>                         return -ENODATA;
> @@ -1601,6 +1660,12 @@ static int asus_ec_probe(struct platform_device *pdev)
>         ec_data->next_update = INITIAL_JIFFIES;
>         dev_set_drvdata(dev, ec_data);
>         ec_data->board_info = pboard_info;
> +       ec_data->sensor_mask = pboard_info->sensors;
> +       ec_data->ext_fan_enabled = pboard_info->ext_fan_capable &&
> +                                  enable_ext_fan;
> +       if (ec_data->ext_fan_enabled)
> +               ec_data->sensor_mask |= SENSOR_FAN_EXT_1 |
> +                                       SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3;
>
>         switch (ec_data->board_info->family) {
>         case family_amd_400_series:
> @@ -1645,7 +1710,7 @@ static int asus_ec_probe(struct platform_device *pdev)
>                 return -EINVAL;
>         }
>
> -       ec_data->nr_sensors = hweight_long(ec_data->board_info->sensors);
> +       ec_data->nr_sensors = hweight_long(ec_data->sensor_mask);
>         ec_data->sensors = devm_kzalloc_objs(dev, struct ec_sensor,
>                                              ec_data->nr_sensors);
>         if (!ec_data->sensors)
> @@ -1745,6 +1810,9 @@ module_exit(asus_ec_exit);
>  module_param_named(mutex_path, mutex_path_override, charp, 0);
>  MODULE_PARM_DESC(mutex_path,
>                  "Override ACPI mutex path used to guard access to hardware");
> +module_param(enable_ext_fan, bool, 0);
> +MODULE_PARM_DESC(enable_ext_fan,
> +                "Enable Fan Extension Card sensors on ROG MAXIMUS XI HERO");
>
>  MODULE_AUTHOR("Eugene Shalygin <eugene.shalygin@gmail.com>");
>  MODULE_DESCRIPTION(
> --
> 2.54.0 (Apple Git-157)
>

Cheers,
Eugene
